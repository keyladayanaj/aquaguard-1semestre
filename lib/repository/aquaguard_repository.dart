import 'package:flutter/material.dart';
import '../model/regiao_risco.dart';
import '../model/nivel_alerta.dart';
import '../model/dado_climatico.dart';
import '../model/regiao_segura.dart';

// ─── Regiões de Risco ───────────────────────────────────────────────────────

const _regioes = [
  RegiaoRisco(
    id: '1',
    nome: 'Vale do Anhangabaú',
    cidade: 'São Paulo - SP',
    nivel: NivelAlerta.critico,
    tipoRisco: TipoRisco.enchente,
    descricao: 'Nível do rio acima do limite crítico. Risco iminente de transbordamento.',
    latitude: -23.5489,
    longitude: -46.6388,
  ),
  RegiaoRisco(
    id: '2',
    nome: 'Morro do Bumba',
    cidade: 'Niterói - RJ',
    nivel: NivelAlerta.critico,
    tipoRisco: TipoRisco.deslizamento,
    descricao: 'Solo saturado após 48h de chuva intensa. Evacuação recomendada.',
    latitude: -22.8833,
    longitude: -43.1036,
  ),
  RegiaoRisco(
    id: '3',
    nome: 'Bairro Anchieta',
    cidade: 'Belo Horizonte - MG',
    nivel: NivelAlerta.atencao,
    tipoRisco: TipoRisco.alagamento,
    descricao: 'Drenagem comprometida. Possibilidade de alagamentos nas próximas horas.',
    latitude: -19.9245,
    longitude: -43.9352,
  ),
  RegiaoRisco(
    id: '4',
    nome: 'Região Metropolitana Norte',
    cidade: 'Recife - PE',
    nivel: NivelAlerta.atencao,
    tipoRisco: TipoRisco.chuvaForte,
    descricao: 'Frente fria avançando. Previsão de chuvas acima de 80mm nas próximas 24h.',
    latitude: -8.0476,
    longitude: -34.8770,
  ),
  RegiaoRisco(
    id: '5',
    nome: 'Centro Histórico',
    cidade: 'Salvador - BA',
    nivel: NivelAlerta.ok,
    tipoRisco: TipoRisco.chuvaForte,
    descricao: 'Situação estável. Monitoramento contínuo em andamento.',
    latitude: -12.9714,
    longitude: -38.5014,
  ),
  RegiaoRisco(
    id: '6',
    nome: 'Zona Sul',
    cidade: 'Porto Alegre - RS',
    nivel: NivelAlerta.ok,
    tipoRisco: TipoRisco.alagamento,
    descricao: 'Níveis dos rios dentro do esperado. Sem riscos imediatos.',
    latitude: -30.0346,
    longitude: -51.2177,
  ),
  RegiaoRisco(
    id: '7',
    nome: 'Serra Gaúcha',
    cidade: 'Caxias do Sul - RS',
    nivel: NivelAlerta.critico,
    tipoRisco: TipoRisco.deslizamento,
    descricao: 'Encostas instáveis. Alerta máximo emitido pela Defesa Civil.',
    latitude: -29.1683,
    longitude: -51.1797,
  ),
];

List<RegiaoRisco> getAllRegioes() => List.unmodifiable(_regioes);

List<RegiaoRisco> getRegioesByNivel(NivelAlerta nivel) =>
    _regioes.where((r) => r.nivel == nivel).toList();

List<RegiaoRisco> getRegioesByTipo(TipoRisco tipo) =>
    _regioes.where((r) => r.tipoRisco == tipo).toList();

// ─── Dados Climáticos ────────────────────────────────────────────────────────

List<DadoClimatico> getDadosClimaticos() => const [
  DadoClimatico(
    titulo: 'Temperatura',
    valor: '24',
    unidade: '°C',
    icone: Icons.thermostat,
  ),
  DadoClimatico(
    titulo: 'Chuva',
    valor: '78',
    unidade: 'mm',
    icone: Icons.water_drop,
  ),
  DadoClimatico(
    titulo: 'Vento',
    valor: '42',
    unidade: 'km/h',
    icone: Icons.air,
  ),
  DadoClimatico(
    titulo: 'Umidade',
    valor: '91',
    unidade: '%',
    icone: Icons.opacity,
  ),
  DadoClimatico(
    titulo: 'Pressão',
    valor: '1008',
    unidade: 'hPa',
    icone: Icons.compress,
  ),
  DadoClimatico(
    titulo: 'UV',
    valor: '3',
    unidade: 'índice',
    icone: Icons.wb_sunny,
  ),
  DadoClimatico(
    titulo: 'Visibilidade',
    valor: '5',
    unidade: 'km',
    icone: Icons.visibility,
  ),
];

// ─── Regiões Seguras ─────────────────────────────────────────────────────────

List<RegiaoSegura> getRegioesSeguras() => const [
  RegiaoSegura(
    nome: 'Escola Estadual Dom Pedro II',
    tipo: 'Abrigo Oficial',
    endereco: 'Av. Paulista, 1234 - Bela Vista',
    distancia: '1,2 km',
    capacidade: 450,
    icone: Icons.school,
  ),
  RegiaoSegura(
    nome: 'Ginásio Municipal Centro',
    tipo: 'Abrigo Emergencial',
    endereco: 'Rua das Flores, 567 - Centro',
    distancia: '2,5 km',
    capacidade: 800,
    icone: Icons.sports_basketball,
  ),
  RegiaoSegura(
    nome: 'Igreja Nossa Senhora da Paz',
    tipo: 'Ponto de Apoio',
    endereco: 'Praça da República, 89',
    distancia: '3,1 km',
    capacidade: 150,
    icone: Icons.church,
  ),
  RegiaoSegura(
    nome: 'Hospital das Clínicas - Ala B',
    tipo: 'Suporte Médico',
    endereco: 'Av. Dr. Enéas, 255 - Cerqueira César',
    distancia: '4,0 km',
    capacidade: 200,
    icone: Icons.local_hospital,
  ),
];
