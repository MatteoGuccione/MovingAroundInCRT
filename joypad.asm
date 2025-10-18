.ORG $8000

start:
    CLI
    LDY #%00000001 ; base
    STY $0000

    LDY #%00000001 ; right
    STY $0001

    LDY #%11111111 ; left
    STY $0002

    ; down
    LDY #%00001111 ;
    STY $0003
    LDY #%00000001 ;
    STY $0004

    ;up
    LDY #%11110000 ;
    STY $0005
    LDY #%11111111 ;
    STY $0006

;#%00000001 up
;#%00000010 down
;#%00000100 left
;#%00001000 right

loop:
    LDA $4000 ;read joypad
    AND #%00000001
    BNE up
    LDA $4000 ;read joypad
    AND #%00000010
    BNE down
    LDA $4000 ;read joypad
    AND #%00000100
    BNE left
    LDA $4000 ;read joypad
    AND #%00001000
    BNE right
black:
    LDA #$00
    STA $0200,X
    JMP loop

up:
    LDA #$00
    STA $0200,X
    CLC
    LDA $0001
    ADC $0006
    STA $0001
    LDA $0001
    ADC $0005
    STA $0001
    LDA #$02
    LDX $0001
    STA $0200,X
    JMP loop


down:
    LDA #$00
    STA $0200,X
    CLC
    LDA $0001
    ADC $0003
    STA $0001
    LDA $0001
    ADC $0004
    STA $0001
    LDA #$02
    LDX $0001
    STA $0200,X
    JMP loop

left:
    LDA #$00
    STA $0200,X
    CLC
    LDA $0001
    ADC $0002
    STA $0001
    LDA #$02
    LDX $0001
    STA $0200,X
    JMP loop

right:
    LDA #$00
    STA $0200,X
    CLC
    LDA $0001
    ADC $0000
    STA $0001
    LDA #$02
    LDX $0001
    STA $0200,X
    JMP loop

nmi:
    RTI
break:
    RTI

.GOTO $FFFA
.DW nmi
.DW start
.DW break