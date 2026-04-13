# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: radandri <radandri@student.42.fr>          +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2026/04/13 07:23:13 by radandri          #+#    #+#              #
#    Updated: 2026/04/13 12:34:37 by radandri         ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

BACKEND_DIR := portfolio-backend
FRONTEND_DIR := portfolio-frontend
MAILER_DIR := portfolio-mailer

# COLOR AND SYMBOL

GREEN := \033[1;32m
RED := \033[1;31m
BLUE := \033[1;34m
RESET := \033[0m

OK := ✔
FAIL := ✖
ARROW := ➜

all: submodules

submodules:
	@echo "$(GREEN)$(OK) Syncing submodules...$(RESET)"
	@git submodule update --init --recursive

submodules-remote:
	@echo "$(GREEN)$(OK) Updating submodules from remote...$(RESET)"
	@git submodule update --init --remote --recursive

# clean:
# 	@echo "$(BLUE)$(ARROW) Removing submodules...$(RESET)"
# 	@git submodule deinit -f --all
# 	@rm -rf .git/modules/*
# 	@git rm -f $(BACKEND_DIR) $(FRONTEND_DIR) $(MAILER_DIR) || true
# 	@echo "$(GREEN)$(OK) Submodules removed.$(RESET)"

re:
	docker compose build
	docker compose up -d --force-recreate

.PHONY: all submodules re #clean