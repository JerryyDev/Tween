/// @desc Spawns and triggers a custom Tween
/// @param {Id.Instance} _alvo Target object instance
/// @param {String} _propriedade Target variable name as string (e.g., "image_xscale")
/// @param {Real} _valor_final Destination value
/// @param {Real} _duracao Duration in frames
/// @param {Function} _ease_func Easing function
/// @param {Function} [_callback] Optional callback function upon completion
function meu_tween(_alvo, _propriedade, _valor_final, _duracao, _ease_func, _callback = undefined) {
    
    // Fetch starting value when tween initiates
    var _valor_inicial = variable_instance_get(_alvo, _propriedade);
    
    // Build tween data structure
    var _novo_tween = {
        alvo: _alvo,
        propriedade: _propriedade,
        valor_inicial: _valor_inicial,
        valor_final: _valor_final,
        duracao: _duracao,
        tempo_atual: 0,
        funcao_ease: _ease_func,
        callback: _callback
    };
    
    // Push to manager queue
    array_push(global.lista_tweens, _novo_tween);
}