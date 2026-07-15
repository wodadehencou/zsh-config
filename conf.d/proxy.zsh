# 代理开关（从 fish gfw/ungfw/goin 转换）
_PROXY_URL="http://127.0.0.1:8118"

gfw() {
  export http_proxy="$_PROXY_URL"  HTTP_PROXY="$_PROXY_URL"
  export https_proxy="$_PROXY_URL" HTTPS_PROXY="$_PROXY_URL"
  echo "proxy on: $_PROXY_URL"
}
alias goin='gfw'

ungfw() {
  unset http_proxy HTTP_PROXY https_proxy HTTPS_PROXY
  echo "proxy off"
}
