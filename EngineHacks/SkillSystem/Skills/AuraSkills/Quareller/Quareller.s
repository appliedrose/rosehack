@Quareller: Inflicts Atk-1, Grd -3 on adjacent foes.
.equ QuarellerID, AuraSkillCheck+4
.thumb
push {r4-r7,lr}
@goes in the battle loop.
@r0 is the attacker
@r1 is the attacker
mov r4, r0
mov r5, r1

CheckSkill:
@now check for the skill
ldr r0, AuraSkillCheck
mov lr, r0
mov r0, r4 @attacker
ldr r1, QuarellerID
mov r2, #3 @are_enemies
mov r3, #1 @range
.short 0xf800
cmp r0, #0
beq Done

@Enemy has 1 Less atk
mov     r0, r4
add     r0,#0x5A    @Move to the attacker's atk.
ldrh    r3,[r0]     @Load the attacker's atk into r3.
sub     r3,#1       @subtract 1 from the attacker's Atk
strh    r3,[r0]     @Store attacker atk

@Enemy has 3 less Def
mov     r0, r4
add     r0,#0x5C    @Move to the attacker's def.
ldrh    r3,[r0]     @Load the attacker's def into r3.
sub     r3,#3       @subtract 1 from the attacker's def
strh    r3,[r0]     @Store attacker def

Done:
pop {r4-r7}
pop {r0}
bx r0
.align
.ltorg
AuraSkillCheck:
@ POIN AuraSkillCheck
@ WORD QuarellerID