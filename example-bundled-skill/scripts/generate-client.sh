#!/bin/bash
# Generate API client boilerplate

SERVICE_NAME="$1"
LANGUAGE="${2:-typescript}"

if [ -z "$SERVICE_NAME" ]; then
    echo "Usage: $0 <service-name> [language]"
    exit 1
fi

echo "Generating $LANGUAGE client for $SERVICE_NAME..."

case "$LANGUAGE" in
    typescript|ts)
        cat << EOF
import axios, { AxiosInstance, AxiosRequestConfig } from 'axios';
import { RateLimiter } from './rate-limiter';
import { RetryHandler } from './retry-handler';

export interface ${SERVICE_NAME}Config {
  baseURL: string;
  apiKey?: string;
  timeout?: number;
  maxRetries?: number;
  rateLimitPerSecond?: number;
}

export class ${SERVICE_NAME}Client {
  private client: AxiosInstance;
  private rateLimiter: RateLimiter;
  private retryHandler: RetryHandler;

  constructor(config: ${SERVICE_NAME}Config) {
    this.client = axios.create({
      baseURL: config.baseURL,
      timeout: config.timeout || 10000,
      headers: {
        'Content-Type': 'application/json',
        ...(config.apiKey && { 'Authorization': \`Bearer \${config.apiKey}\` })
      }
    });

    this.rateLimiter = new RateLimiter(config.rateLimitPerSecond || 10);
    this.retryHandler = new RetryHandler(config.maxRetries || 3);

    this.setupInterceptors();
  }

  private setupInterceptors(): void {
    // Request interceptor for rate limiting
    this.client.interceptors.request.use(async (config) => {
      await this.rateLimiter.acquire();
      return config;
    });

    // Response interceptor for retry logic
    this.client.interceptors.response.use(
      response => response,
      error => this.retryHandler.handleError(error, this.client)
    );
  }

  protected async request<T>(config: AxiosRequestConfig & { retryable?: boolean }): Promise<T> {
    const response = await this.client.request(config);
    return response.data;
  }

  // Add API methods here
}
EOF
        ;;

    python|py)
        cat << EOF
import time
import requests
from typing import Optional, Dict, Any
from urllib.parse import urljoin
from tenacity import retry, stop_after_attempt, wait_exponential

class ${SERVICE_NAME}Client:
    def __init__(
        self,
        base_url: str,
        api_key: Optional[str] = None,
        timeout: int = 10,
        max_retries: int = 3,
        rate_limit_per_second: int = 10
    ):
        self.base_url = base_url
        self.timeout = timeout
        self.max_retries = max_retries
        self.rate_limit_delay = 1.0 / rate_limit_per_second
        self.last_request_time = 0

        self.session = requests.Session()
        self.session.headers.update({
            'Content-Type': 'application/json'
        })

        if api_key:
            self.session.headers['Authorization'] = f'Bearer {api_key}'

    def _rate_limit(self):
        """Apply rate limiting"""
        current_time = time.time()
        time_since_last = current_time - self.last_request_time
        if time_since_last < self.rate_limit_delay:
            time.sleep(self.rate_limit_delay - time_since_last)
        self.last_request_time = time.time()

    @retry(
        stop=stop_after_attempt(3),
        wait=wait_exponential(multiplier=1, min=4, max=10)
    )
    def _request(
        self,
        method: str,
        path: str,
        **kwargs
    ) -> Dict[str, Any]:
        """Make HTTP request with retry logic"""
        self._rate_limit()

        url = urljoin(self.base_url, path)
        response = self.session.request(
            method=method,
            url=url,
            timeout=self.timeout,
            **kwargs
        )
        response.raise_for_status()
        return response.json()

    # Add API methods here
EOF
        ;;

    *)
        echo "Unsupported language: $LANGUAGE"
        exit 1
        ;;
esac

echo "Client generated successfully!"