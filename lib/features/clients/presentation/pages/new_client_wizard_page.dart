import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/constants/app_constants.dart';
import '../../data/briefing_generator.dart';
import '../../domain/entities/client.dart';
import '../providers/clients_provider.dart';

const _uuid = Uuid();

/// Assistente de cadastro de cliente em etapas: dados básicos, seguidos do
/// briefing inteligente (perguntas estratégicas) e, por fim, a estratégia
/// sugerida automaticamente a partir das respostas.
///
/// Quando [existingClient] é informado, o formulário abre pré-preenchido e
/// salva atualizando o cliente em vez de criar um novo.
class NewClientWizardPage extends ConsumerStatefulWidget {
  final Client? existingClient;

  const NewClientWizardPage({super.key, this.existingClient});

  @override
  ConsumerState<NewClientWizardPage> createState() =>
      _NewClientWizardPageState();
}

class _NewClientWizardPageState extends ConsumerState<NewClientWizardPage> {
  int _step = 0;
  bool _strategyGenerated = false;

  late final TextEditingController _nameController;
  late final TextEditingController _companyController;
  late final TextEditingController _whatsappController;
  late final TextEditingController _instagramController;

  late final TextEditingController _objectivesController;
  late final TextEditingController _targetAudienceController;
  late final TextEditingController _competitorsController;
  late final TextEditingController _differentiatorsController;
  late final TextEditingController _desiredEmotionController;
  late final TextEditingController _servicesController;
  late final TextEditingController _problemController;
  late final TextEditingController _personalityController;

  String? _generatedStrategy;

  bool get _isEditing => widget.existingClient != null;

  @override
  void initState() {
    super.initState();
    final client = widget.existingClient;
    _nameController = TextEditingController(text: client?.name ?? '');
    _companyController = TextEditingController(text: client?.company ?? '');
    _whatsappController = TextEditingController(text: client?.whatsapp ?? '');
    _instagramController =
        TextEditingController(text: client?.instagram ?? '');
    _objectivesController =
        TextEditingController(text: client?.objectives ?? '');
    _targetAudienceController =
        TextEditingController(text: client?.targetAudience ?? '');
    _competitorsController =
        TextEditingController(text: client?.competitors ?? '');
    _differentiatorsController =
        TextEditingController(text: client?.differentiators ?? '');
    _desiredEmotionController =
        TextEditingController(text: client?.desiredEmotion ?? '');
    _servicesController =
        TextEditingController(text: client?.servicesOffered ?? '');
    _problemController =
        TextEditingController(text: client?.problemSolved ?? '');
    _personalityController =
        TextEditingController(text: client?.personality ?? '');
    _generatedStrategy = client?.generatedStrategy;
    _strategyGenerated = _generatedStrategy != null;
  }

  @override
  void dispose() {
    for (final c in [
      _nameController,
      _companyController,
      _whatsappController,
      _instagramController,
      _objectivesController,
      _targetAudienceController,
      _competitorsController,
      _differentiatorsController,
      _desiredEmotionController,
      _servicesController,
      _problemController,
      _personalityController,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  void _generateStrategy() {
    setState(() {
      _generatedStrategy = BriefingGenerator.generate(
        objectives: _objectivesController.text,
        targetAudience: _targetAudienceController.text,
        competitors: _competitorsController.text,
        differentiators: _differentiatorsController.text,
        desiredEmotion: _desiredEmotionController.text,
        servicesOffered: _servicesController.text,
        problemSolved: _problemController.text,
        personality: _personalityController.text,
      );
      _strategyGenerated = true;
      _step = 2;
    });
  }

  void _saveClient() {
    final client = Client(
      id: widget.existingClient?.id ?? _uuid.v4(),
      name: _nameController.text.trim(),
      firstContactDate: widget.existingClient?.firstContactDate ?? DateTime.now(),
      company: _companyController.text.trim().isEmpty
          ? null
          : _companyController.text.trim(),
      whatsapp: _whatsappController.text.trim().isEmpty
          ? null
          : _whatsappController.text.trim(),
      instagram: _instagramController.text.trim().isEmpty
          ? null
          : _instagramController.text.trim(),
      objectives: _objectivesController.text.trim(),
      targetAudience: _targetAudienceController.text.trim(),
      competitors: _competitorsController.text.trim(),
      differentiators: _differentiatorsController.text.trim(),
      desiredEmotion: _desiredEmotionController.text.trim(),
      servicesOffered: _servicesController.text.trim(),
      problemSolved: _problemController.text.trim(),
      personality: _personalityController.text.trim(),
      generatedStrategy: _generatedStrategy,
    );
    if (_isEditing) {
      ref.read(clientsProvider.notifier).update(client);
    } else {
      ref.read(clientsProvider.notifier).add(client);
    }
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Editar cliente' : 'Novo cliente'),
      ),
      body: Stepper(
        currentStep: _step,
        onStepContinue: () {
          if (_step == 0) {
            if (_nameController.text.trim().isEmpty) return;
            setState(() => _step = 1);
          } else if (_step == 1) {
            _generateStrategy();
          } else {
            _saveClient();
          }
        },
        onStepCancel: () {
          if (_step > 0) setState(() => _step -= 1);
        },
        controlsBuilder: (context, details) => Padding(
          padding: const EdgeInsets.only(top: AppSpacing.md),
          child: Row(
            children: [
              FilledButton(
                onPressed: details.onStepContinue,
                child: Text(_step == 2 ? 'Salvar cliente' : 'Continuar'),
              ),
              const SizedBox(width: AppSpacing.sm),
              if (_step > 0)
                TextButton(
                  onPressed: details.onStepCancel,
                  child: const Text('Voltar'),
                ),
            ],
          ),
        ),
        steps: [
          Step(
            title: const Text('Dados básicos'),
            isActive: _step >= 0,
            state: _step > 0 ? StepState.complete : StepState.indexed,
            content: Column(
              children: [
                TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(labelText: 'Nome *'),
                ),
                const SizedBox(height: AppSpacing.md),
                TextField(
                  controller: _companyController,
                  decoration: const InputDecoration(labelText: 'Empresa'),
                ),
                const SizedBox(height: AppSpacing.md),
                TextField(
                  controller: _whatsappController,
                  decoration: const InputDecoration(labelText: 'WhatsApp'),
                ),
                const SizedBox(height: AppSpacing.md),
                TextField(
                  controller: _instagramController,
                  decoration: const InputDecoration(labelText: 'Instagram'),
                ),
              ],
            ),
          ),
          Step(
            title: const Text('Briefing inteligente'),
            isActive: _step >= 1,
            state: _strategyGenerated ? StepState.complete : StepState.indexed,
            content: Column(
              children: [
                _BriefingField(
                  controller: _objectivesController,
                  label: 'Qual o objetivo do cliente com o marketing?',
                ),
                _BriefingField(
                  controller: _targetAudienceController,
                  label: 'Quem é o público-alvo?',
                ),
                _BriefingField(
                  controller: _competitorsController,
                  label: 'Quem são os concorrentes?',
                ),
                _BriefingField(
                  controller: _differentiatorsController,
                  label: 'Quais são os diferenciais?',
                ),
                _BriefingField(
                  controller: _desiredEmotionController,
                  label: 'Qual emoção deseja transmitir?',
                ),
                _BriefingField(
                  controller: _servicesController,
                  label: 'Quais serviços/produtos vende?',
                ),
                _BriefingField(
                  controller: _problemController,
                  label: 'Qual problema resolve?',
                ),
                _BriefingField(
                  controller: _personalityController,
                  label: 'Qual a personalidade da marca?',
                ),
              ],
            ),
          ),
          Step(
            title: const Text('Estratégia gerada'),
            isActive: _step >= 2,
            content: _generatedStrategy == null
                ? const Text('Gere a estratégia na etapa anterior.')
                : Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: Text(_generatedStrategy!),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class _BriefingField extends StatelessWidget {
  final TextEditingController controller;
  final String label;

  const _BriefingField({required this.controller, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(labelText: label),
        maxLines: 2,
      ),
    );
  }
}
