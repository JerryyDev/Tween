var _tamanho = array_length(global.lista_tweens);

// Loop backwards to safely remove finished tweens
for (var i = _tamanho - 1; i >= 0; i--) {
    var _tw = global.lista_tweens[i];
    
    // Cancel tween if the target instance no longer exists
    if (!instance_exists(_tw.alvo)) {
        array_delete(global.lista_tweens, i, 1);
        continue;
    }
    
    // Advance frame time
    _tw.tempo_atual++;
    
    // Normalize progress between 0.0 and 1.0
    var _progresso = clamp(_tw.tempo_atual / _tw.duracao, 0, 1);
    
    // Apply easing formula
    var _fator = _tw.funcao_ease(_progresso);
    
    // Calculate current interpolated value
    var _valor_atual = lerp(_tw.valor_inicial, _tw.valor_final, _fator);
    
    // Update instance variable dynamically
    variable_instance_set(_tw.alvo, _tw.propriedade, _valor_atual);
    
    // Handle completion
    if (_progresso >= 1) {
        if (_tw.callback != undefined) {
            _tw.callback(); // Execute callback function if provided
        }
        array_delete(global.lista_tweens, i, 1);
    }
}