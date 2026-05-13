-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 25/03/2026 às 12:09
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `sgm_db`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `ambientes`
--

CREATE TABLE `ambientes` (
  `id_ambiente` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `id_bloco` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `ambientes`
--

INSERT INTO `ambientes` (`id_ambiente`, `nome`, `id_bloco`) VALUES
(1, 'Recepção', 1),
(2, 'Copa', 1),
(3, 'Linha 1', 2),
(4, 'Sala A101', 3),
(5, 'Sala A102', 3),
(6, 'Lab. de Informática 1', 4),
(7, 'Lab. de Química', 4),
(8, 'Quadra Principal', 5);

-- --------------------------------------------------------

--
-- Estrutura para tabela `blocos`
--

CREATE TABLE `blocos` (
  `id_bloco` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `descricao` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `blocos`
--

INSERT INTO `blocos` (`id_bloco`, `nome`, `descricao`) VALUES
(1, 'Bloco Administrativo', NULL),
(2, 'Produção', NULL),
(3, 'Bloco de Aulas A', 'Salas de aula teóricas do 1º ao 3º andar'),
(4, 'Bloco de Laboratórios', 'Laboratórios de informática, química e biologia'),
(5, 'Ginásio Poliesportivo', 'Quadras, arquibancadas e vestiários');

-- --------------------------------------------------------

--
-- Estrutura para tabela `chamados`
--

CREATE TABLE `chamados` (
  `id_chamado` int(11) NOT NULL,
  `descricao_problema` text NOT NULL,
  `data_abertura` datetime DEFAULT current_timestamp(),
  `status` enum('aberto','agendado','em_execucao','concluido','fechado','cancelado') DEFAULT 'aberto',
  `prioridade` enum('baixa','media','alta','urgente') DEFAULT 'baixa',
  `data_previsao_conclusao` date DEFAULT NULL,
  `solucao_tecnica` text DEFAULT NULL,
  `tempo_gasto_minutos` int(11) DEFAULT NULL,
  `data_fechamento` datetime DEFAULT NULL,
  `id_solicitante` int(11) NOT NULL,
  `id_tecnico` int(11) DEFAULT NULL,
  `id_ambiente` int(11) NOT NULL,
  `id_tipo_servico` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `chamados`
--

INSERT INTO `chamados` (`id_chamado`, `descricao_problema`, `data_abertura`, `status`, `prioridade`, `data_previsao_conclusao`, `solucao_tecnica`, `tempo_gasto_minutos`, `data_fechamento`, `id_solicitante`, `id_tecnico`, `id_ambiente`, `id_tipo_servico`) VALUES
(1, 'caiu o telhado', '2026-02-11 09:15:53', 'aberto', 'baixa', NULL, NULL, NULL, NULL, 4, NULL, 3, 2),
(2, 'Ar condicionado pingando água na recepção.', '2026-02-22 10:00:00', 'aberto', 'media', NULL, NULL, NULL, NULL, 3, NULL, 1, 3),
(3, 'Lâmpada queimada no fundo da sala.', '2026-02-23 14:30:00', 'agendado', 'baixa', '2026-02-26', NULL, NULL, NULL, 7, 2, 4, 1),
(4, 'Vazamento muito forte na pia da copa.', '2026-02-24 09:15:00', 'em_execucao', 'urgente', '2026-02-25', NULL, NULL, NULL, 8, 5, 2, 2),
(5, 'Fechadura da porta quebrou, não conseguimos trancar o lab.', '2026-02-24 11:45:00', 'concluido', 'alta', '2026-02-25', 'Fechadura substituída por uma nova do almoxarifado e dobradiças lubrificadas.', 90, NULL, 7, 6, 6, 5),
(6, 'Curto-circuito em uma das tomadas da quadra.', '2026-02-25 07:20:00', 'fechado', 'urgente', '2026-02-25', 'Disjuntor trocado e fiação refeita com isolamento.', 60, '2026-02-25 08:30:00', 3, 2, 8, 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `chamados_anexos`
--

CREATE TABLE `chamados_anexos` (
  `id_anexo` int(11) NOT NULL,
  `caminho_arquivo` varchar(255) NOT NULL,
  `tipo_anexo` enum('abertura','conclusao') NOT NULL,
  `data_upload` datetime DEFAULT current_timestamp(),
  `id_chamado` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `chamados_anexos`
--

INSERT INTO `chamados_anexos` (`id_anexo`, `caminho_arquivo`, `tipo_anexo`, `data_upload`, `id_chamado`) VALUES
(1, 'uploads/chamados/foto_ar_pingando.jpg', 'abertura', '2026-02-22 10:05:00', 2),
(2, 'uploads/chamados/foto_vazamento_copa.png', 'abertura', '2026-02-24 09:20:00', 4),
(3, 'uploads/chamados/foto_fechadura_velha.jpg', 'abertura', '2026-02-24 11:50:00', 5),
(4, 'uploads/chamados/foto_fechadura_nova.jpg', 'conclusao', '2026-02-24 16:00:00', 5);

-- --------------------------------------------------------

--
-- Estrutura para tabela `chamados_comentarios`
--

CREATE TABLE `chamados_comentarios` (
  `id_comentario` int(11) NOT NULL,
  `texto` text NOT NULL,
  `data_envio` datetime DEFAULT current_timestamp(),
  `id_chamado` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `chamados_comentarios`
--

INSERT INTO `chamados_comentarios` (`id_comentario`, `texto`, `data_envio`, `id_chamado`, `id_usuario`) VALUES
(1, 'Por favor, verificar o mais rápido possível pois a água está escorrendo para os computadores.', '2026-02-22 10:15:00', 2, 3),
(2, 'O material para conserto da pia já foi solicitado no estoque, aguardando liberação.', '2026-02-24 10:00:00', 4, 5),
(3, 'Estoque liberado, iniciando o serviço agora.', '2026-02-24 13:30:00', 4, 5),
(4, 'Excelente trabalho da equipe, a porta ficou ótima!', '2026-02-25 08:00:00', 5, 7);

-- --------------------------------------------------------

--
-- Estrutura para tabela `tipos_servico`
--

CREATE TABLE `tipos_servico` (
  `id_tipo` int(11) NOT NULL,
  `nome` varchar(50) NOT NULL,
  `descricao` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `tipos_servico`
--

INSERT INTO `tipos_servico` (`id_tipo`, `nome`, `descricao`) VALUES
(1, 'Elétrica', NULL),
(2, 'Hidráulica', NULL),
(3, 'Ar Condicionado', NULL),
(4, 'Civil/Predial', NULL),
(5, 'Marcenaria', 'Reparos em portas, janelas e móveis de madeira'),
(6, 'Pintura', 'Serviços de pintura interna, externa e demarcações'),
(7, 'Redes/TI', 'Cabeamento estruturado, roteadores e racks');

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuarios`
--

CREATE TABLE `usuarios` (
  `id_usuario` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `senha_hash` varchar(255) NOT NULL,
  `perfil` enum('solicitante','tecnico','gestor') NOT NULL DEFAULT 'solicitante',
  `ativo` tinyint(1) DEFAULT 1,
  `data_criacao` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `usuarios`
--

INSERT INTO `usuarios` (`id_usuario`, `nome`, `email`, `senha_hash`, `perfil`, `ativo`, `data_criacao`) VALUES
(1, 'Admin Gestor', 'admin@sgm.com', '$2y$10$OWj1KJGo9RJzCHaPsY40fOifXqDfA7pYlj/1nAe5b7bpQaKhPjxCK', 'gestor', 1, '2026-02-04 11:41:18'),
(2, 'João Técnico', 'tecnico@sgm.com', '$2y$10$OWj1KJGo9RJzCHaPsY40fOifXqDfA7pYlj/1nAe5b7bpQaKhPjxCK', 'tecnico', 1, '2026-02-04 11:41:18'),
(3, 'Maria Solicitante', 'usuario@sgm.com', '$2y$10$OWj1KJGo9RJzCHaPsY40fOifXqDfA7pYlj/1nAe5b7bpQaKhPjxCK', 'solicitante', 1, '2026-02-04 11:41:18'),
(4, 'Hugo', 'hugo@sgm.com', '$2y$10$OWj1KJGo9RJzCHaPsY40fOifXqDfA7pYlj/1nAe5b7bpQaKhPjxCK', 'gestor', 1, '2026-02-06 07:24:26'),
(5, 'Carlos Técnico', 'carlos.tec@sgm.com', '$2y$10$OWj1KJGo9RJzCHaPsY40fOifXqDfA7pYlj/1nAe5b7bpQaKhPjxCK', 'tecnico', 1, '2026-02-20 08:30:00'),
(6, 'Ana Técnica', 'ana.tec@sgm.com', '$2y$10$OWj1KJGo9RJzCHaPsY40fOifXqDfA7pYlj/1nAe5b7bpQaKhPjxCK', 'tecnico', 1, '2026-02-20 08:30:00'),
(7, 'Pedro Solicitante', 'pedro@sgm.com', '$2y$10$OWj1KJGo9RJzCHaPsY40fOifXqDfA7pYlj/1nAe5b7bpQaKhPjxCK', 'solicitante', 1, '2026-02-21 09:15:00'),
(8, 'Luiza Solicitante', 'luiza@sgm.com', '$2y$10$OWj1KJGo9RJzCHaPsY40fOifXqDfA7pYlj/1nAe5b7bpQaKhPjxCK', 'solicitante', 1, '2026-02-21 09:20:00');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `ambientes`
--
ALTER TABLE `ambientes`
  ADD PRIMARY KEY (`id_ambiente`),
  ADD KEY `fk_ambientes_blocos` (`id_bloco`);

--
-- Índices de tabela `blocos`
--
ALTER TABLE `blocos`
  ADD PRIMARY KEY (`id_bloco`);

--
-- Índices de tabela `chamados`
--
ALTER TABLE `chamados`
  ADD PRIMARY KEY (`id_chamado`),
  ADD KEY `fk_chamados_solicitante` (`id_solicitante`),
  ADD KEY `fk_chamados_tecnico` (`id_tecnico`),
  ADD KEY `fk_chamados_ambiente` (`id_ambiente`),
  ADD KEY `fk_chamados_tipo` (`id_tipo_servico`);

--
-- Índices de tabela `chamados_anexos`
--
ALTER TABLE `chamados_anexos`
  ADD PRIMARY KEY (`id_anexo`),
  ADD KEY `fk_anexos_chamados` (`id_chamado`);

--
-- Índices de tabela `chamados_comentarios`
--
ALTER TABLE `chamados_comentarios`
  ADD PRIMARY KEY (`id_comentario`),
  ADD KEY `fk_comentarios_chamado` (`id_chamado`),
  ADD KEY `fk_comentarios_usuario` (`id_usuario`);

--
-- Índices de tabela `tipos_servico`
--
ALTER TABLE `tipos_servico`
  ADD PRIMARY KEY (`id_tipo`);

--
-- Índices de tabela `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `idx_email` (`email`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `ambientes`
--
ALTER TABLE `ambientes`
  MODIFY `id_ambiente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de tabela `blocos`
--
ALTER TABLE `blocos`
  MODIFY `id_bloco` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `chamados`
--
ALTER TABLE `chamados`
  MODIFY `id_chamado` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `chamados_anexos`
--
ALTER TABLE `chamados_anexos`
  MODIFY `id_anexo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `chamados_comentarios`
--
ALTER TABLE `chamados_comentarios`
  MODIFY `id_comentario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `tipos_servico`
--
ALTER TABLE `tipos_servico`
  MODIFY `id_tipo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de tabela `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `ambientes`
--
ALTER TABLE `ambientes`
  ADD CONSTRAINT `fk_ambientes_blocos` FOREIGN KEY (`id_bloco`) REFERENCES `blocos` (`id_bloco`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `chamados`
--
ALTER TABLE `chamados`
  ADD CONSTRAINT `fk_chamados_ambiente` FOREIGN KEY (`id_ambiente`) REFERENCES `ambientes` (`id_ambiente`),
  ADD CONSTRAINT `fk_chamados_solicitante` FOREIGN KEY (`id_solicitante`) REFERENCES `usuarios` (`id_usuario`),
  ADD CONSTRAINT `fk_chamados_tecnico` FOREIGN KEY (`id_tecnico`) REFERENCES `usuarios` (`id_usuario`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_chamados_tipo` FOREIGN KEY (`id_tipo_servico`) REFERENCES `tipos_servico` (`id_tipo`);

--
-- Restrições para tabelas `chamados_anexos`
--
ALTER TABLE `chamados_anexos`
  ADD CONSTRAINT `fk_anexos_chamados` FOREIGN KEY (`id_chamado`) REFERENCES `chamados` (`id_chamado`) ON DELETE CASCADE;

--
-- Restrições para tabelas `chamados_comentarios`
--
ALTER TABLE `chamados_comentarios`
  ADD CONSTRAINT `fk_comentarios_chamado` FOREIGN KEY (`id_chamado`) REFERENCES `chamados` (`id_chamado`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_comentarios_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
