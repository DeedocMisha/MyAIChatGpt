#!/bin/sh

echo "Установка моделей"
ollama pull llama3.1:8b
ollama pull bambucha/saiga-llama3:8b
ollama pull deepseek-coder:6.7b
ollama pull nomic-embed-text
echo "Все Модели готовы к работе!!!"

wait
