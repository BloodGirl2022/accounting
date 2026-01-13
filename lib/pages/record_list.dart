import 'package:flutter/material.dart';

class RecordListPage extends StatefulWidget {
  const RecordListPage({super.key});

  @override
  State<RecordListPage> createState() => _RecordListPageState();
}

class _RecordListPageState extends State<RecordListPage> {
  // 这里只是占位，后面你会换成数据库数据
  final List<String> _records = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('记账'),
      ),
      body: _buildBody(),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddRecordSheet,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildBody() {
    if (_records.isEmpty) {
      return const Center(
        child: Text(
          '还没有记录\n点右下角 + 记一笔',
          textAlign: TextAlign.center,
        ),
      );
    }

    return ListView.builder(
      itemCount: _records.length,
      itemBuilder: (context, index) {
        return ListTile(
          title: Text(_records[index]),
        );
      },
    );
  }

  void _showAddRecordSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) {
        return _AddRecordSheet(
          onSave: (String itemName) {
            setState(() {
              _records.add(itemName);
            });
          },
        );
      },
    );
  }
}

class _AddRecordSheet extends StatefulWidget {
  final void Function(String itemName) onSave;

  const _AddRecordSheet({required this.onSave});

  @override
  State<_AddRecordSheet> createState() => _AddRecordSheetState();
}

class _AddRecordSheetState extends State<_AddRecordSheet> {
  final TextEditingController _itemNameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();

  DateTime _selectedDate = DateTime.now();
  int _selectedCard = 1;
  bool _showMore = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
        top: 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildItemNameField(),
          _buildPriceField(),
          _buildCardField(),
          _buildDateField(),
          _buildMoreButton(),
          if (_showMore) _buildMoreFields(),
          const SizedBox(height: 16),
          _buildSaveButton(),
        ],
      ),
    );
  }

  Widget _buildItemNameField() {
    return TextField(
      controller: _itemNameController,
      decoration: const InputDecoration(
        labelText: '物品名称 *',
      ),
    );
  }

  Widget _buildPriceField() {
    return TextField(
      controller: _priceController,
      keyboardType: TextInputType.number,
      decoration: const InputDecoration(
        labelText: '金额 *',
      ),
    );
  }

  Widget _buildCardField() {
    return DropdownButtonFormField<int>(
      value: _selectedCard,
      items: const [
        DropdownMenuItem(value: 1, child: Text('默认卡')),
        DropdownMenuItem(value: 2, child: Text('信用卡')),
      ],
      onChanged: (value) {
        if (value != null) {
          setState(() {
            _selectedCard = value;
          });
        }
      },
      decoration: const InputDecoration(
        labelText: '消费卡 *',
      ),
    );
  }

  Widget _buildDateField() {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: const Text('消费日期 *'),
      subtitle: Text(
        '${_selectedDate.year}-${_selectedDate.month}-${_selectedDate.day}',
      ),
      onTap: _pickDate,
    );
  }

  Widget _buildMoreButton() {
    return Align(
      alignment: Alignment.centerLeft,
      child: TextButton(
        onPressed: () {
          setState(() {
            _showMore = !_showMore;
          });
        },
        child: Text(_showMore ? '收起更多' : '更多'),
      ),
    );
  }

  Widget _buildMoreFields() {
    return TextField(
      decoration: const InputDecoration(
        labelText: '备注',
      ),
    );
  }

  Widget _buildSaveButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _save,
        child: const Text('保存'),
      ),
    );
  }

  void _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _save() {
    final itemName = _itemNameController.text.trim();
    final priceText = _priceController.text.trim();

    if (itemName.isEmpty || priceText.isEmpty) {
      return;
    }

    widget.onSave(itemName);
    Navigator.of(context).pop();
  }
}
