luaDebugMode = true

function onCreate()
    precacheImage('HURTNOTE_splash')
end

function onCreatePost()
    for i = 0, getProperty('unspawnNotes.length') - 1 do
        if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'New Hurt Note' then
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'noteSkins/New-HURTNOTE_assets')
            setPropertyFromGroup('unspawnNotes', i, 'noteSplashData.texture', 'noteSplashes/New-HURTnoteSplashes')
            setPropertyFromGroup('unspawnNotes', i, 'ignoreNote', true)
            setPropertyFromGroup('unspawnNotes', i, 'hitCausesMiss', true)
            setPropertyFromGroup('unspawnNotes', i, 'hitHealth', 0)
            setPropertyFromGroup('unspawnNotes', i, 'missHealth', 0)
            setPropertyFromGroup('unspawnNotes', i, 'color', getColorFromHex('FF0000'))
        end
    end
end

function goodNoteHit(id, direction, noteType, isSustainNote)
    if noteType == 'New Hurt Note' then
        setProperty('health', getProperty('health') - 0.09)
        triggerHurtEffects()
    end
end

function opponentNoteHit(id, direction, noteType, isSustainNote)
    if noteType == 'New Hurt Note' then
        setProperty('health', getProperty('health') + 0.09)
        triggerHurtEffects()
    end
end

function triggerHurtEffects()
    cameraFlash('camHUD', 'FF0000', 0.2, true)
    cameraShake('camGame', 0.02, 0.2)
    cameraShake('camHUD', 0.02, 0.2)
end