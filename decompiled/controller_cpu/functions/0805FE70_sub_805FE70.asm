; ============================================================================
; Function: sub_805FE70
; Address:  0x0805FE70 - 0x0806011C (size=684 bytes, chunks=1)
; Callers (1):
;   <- 0x08066BDA (sub_8066B96) [Code_Near_Call]
; Callees (39):
;   -> 0x08030648 (sub_8030648) [Code_Near_Call]
;   -> 0x08060CD6 (sub_8060CD6) [Code_Near_Call]
;   -> 0x08060D08 (sub_8060D08) [Code_Near_Call]
;   -> 0x08060D1E (sub_8060D1E) [Code_Near_Call]
;   -> 0x08060C4C (sub_8060C4C) [Code_Near_Call]
;   -> 0x08060C62 (sub_8060C62) [Code_Near_Call]
;   -> 0x08060C78 (sub_8060C78) [Code_Near_Call]
;   -> 0x08060C8E (sub_8060C8E) [Code_Near_Call]
;   -> 0x08060CC0 (sub_8060CC0) [Code_Near_Call]
;   -> 0x08040724 (sub_8040724) [Code_Near_Call]
;   -> 0x0806011C (sub_806011C) [Code_Near_Call]
;   -> 0x08060180 (sub_8060180) [Code_Near_Call]
;   -> 0x080601D4 (sub_80601D4) [Code_Near_Call]
;   -> 0x080601EE (sub_80601EE) [Code_Near_Call]
;   -> 0x08060208 (sub_8060208) [Code_Near_Call]
;   -> 0x0806025C (sub_806025C) [Code_Near_Call]
;   -> 0x08060276 (sub_8060276) [Code_Near_Call]
;   -> 0x08060290 (sub_8060290) [Code_Near_Call]
;   -> 0x080602AA (sub_80602AA) [Code_Near_Call]
;   -> 0x080602C4 (sub_80602C4) [Code_Near_Call]
;   -> 0x080602DE (sub_80602DE) [Code_Near_Call]
;   -> 0x080602F8 (sub_80602F8) [Code_Near_Call]
;   -> 0x0806033C (sub_806033C) [Code_Near_Call]
;   -> 0x08060356 (sub_8060356) [Code_Near_Call]
;   -> 0x08060370 (sub_8060370) [Code_Near_Call]
;   -> 0x0806038A (sub_806038A) [Code_Near_Call]
;   -> 0x080603A4 (sub_80603A4) [Code_Near_Call]
;   -> 0x080603BE (sub_80603BE) [Code_Near_Call]
;   -> 0x080603D8 (sub_80603D8) [Code_Near_Call]
;   -> 0x080605D8 (sub_80605D8) [Code_Near_Call]
;   -> 0x080605F2 (sub_80605F2) [Code_Near_Call]
;   -> 0x0806060C (sub_806060C) [Code_Near_Call]
;   -> 0x08060630 (sub_8060630) [Code_Near_Call]
;   -> 0x0806064A (sub_806064A) [Code_Near_Call]
;   -> 0x08060664 (sub_8060664) [Code_Near_Call]
;   -> 0x0806067E (sub_806067E) [Code_Near_Call]
;   -> 0x08060698 (sub_8060698) [Code_Near_Call]
;   -> 0x080606DC (sub_80606DC) [Code_Near_Call]
;   -> 0x080606F6 (sub_80606F6) [Code_Near_Call]
; ============================================================================

sub_805FE70:
  ; XREF IN: 0x08066BDA(Code_Near_Call)
  0805FE70  F8B5              PUSH    {R3-R7,LR}
  0805FE72  0746              MOV     R7, R0
  0805FE74  0C46              MOV     R4, R1
  0805FE76  1546              MOV     R5, R2
  0805FE78  1E46              MOV     R6, R3
  0805FE7A  0321              MOVS    R1, #3
  0805FE7C  00A8              ADD     R0, SP, #0x18+var_18
  0805FE7E  D0F7E3FB          BL      sub_8030648  ; XREF OUT: 0x08030648:sub_8030648
  0805FE82  002F              CMP     R7, #0
  0805FE84  00F04081          BEQ.W   loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
  0805FE88  FF27              MOVS    R7, #0xFF
  0805FE8A  8DF80170          STRB.W  R7, [SP,#0x18+var_17]
  0805FE8E  DFF8200D          LDR.W   R0, =unk_20001044  ; XREF OUT: 0x08060BB0:off_8060BB0, 0x20001044:unk_20001044
  0805FE92  90F81C13          LDRB.W  R1, [R0,#(byte_20001360 - 0x20001044)]  ; XREF OUT: 0x20001360:byte_20001360
  0805FE96  F1B1              CBZ     R1, loc_805FED6  ; XREF OUT: 0x0805FED6:loc_805FED6
  0805FE98  8DF80010          STRB.W  R1, [SP,#0x18+var_18]
  0805FE9C  90F81C03          LDRB.W  R0, [R0,#(byte_20001360 - 0x20001044)]  ; XREF OUT: 0x20001360:byte_20001360
  0805FEA0  0228              CMP     R0, #2
  0805FEA2  18BF              IT NE
  0805FEA4  0328              CMPNE   R0, #3
  0805FEA6  04D0              BEQ     loc_805FEB2  ; XREF OUT: 0x0805FEB2:loc_805FEB2
  0805FEA8  0428              CMP     R0, #4
  0805FEAA  08D0              BEQ     loc_805FEBE  ; XREF OUT: 0x0805FEBE:loc_805FEBE
  0805FEAC  0728              CMP     R0, #7
  0805FEAE  0CD0              BEQ     loc_805FECA  ; XREF OUT: 0x0805FECA:loc_805FECA
  0805FEB0  28E1              B       def_805FF4A; jumptable 0805FF4A default case, cases 29,30  ; XREF OUT: 0x08060104:def_805FF4A
loc_805FEB2:
  ; XREF IN: 0x0805FEA6(Code_Near_Jump)
  0805FEB2  00AA              ADD     R2, SP, #0x18+var_18
  0805FEB4  2946              MOV     R1, R5
  0805FEB6  2046              MOV     R0, R4
  0805FEB8  00F00DFF          BL      sub_8060CD6  ; XREF OUT: 0x08060CD6:sub_8060CD6
  0805FEBC  24E1              B       loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
loc_805FEBE:
  ; XREF IN: 0x0805FEAA(Code_Near_Jump)
  0805FEBE  00AA              ADD     R2, SP, #0x18+var_18
  0805FEC0  2946              MOV     R1, R5
  0805FEC2  2046              MOV     R0, R4
  0805FEC4  00F020FF          BL      sub_8060D08  ; XREF OUT: 0x08060D08:sub_8060D08
  0805FEC8  1EE1              B       loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
loc_805FECA:
  ; XREF IN: 0x0805FEAE(Code_Near_Jump)
  0805FECA  00AA              ADD     R2, SP, #0x18+var_18
  0805FECC  2946              MOV     R1, R5
  0805FECE  2046              MOV     R0, R4
  0805FED0  00F025FF          BL      sub_8060D1E  ; XREF OUT: 0x08060D1E:sub_8060D1E
  0805FED4  18E1              B       loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
loc_805FED6:
  ; XREF IN: 0x0805FE96(Code_Near_Jump)
  0805FED6  90F84A12          LDRB.W  R1, [R0,#(byte_2000128E - 0x20001044)]  ; XREF OUT: 0x2000128E:byte_2000128E
  0805FEDA  61B3              CBZ     R1, loc_805FF36  ; XREF OUT: 0x0805FF36:loc_805FF36
  0805FEDC  8DF80010          STRB.W  R1, [SP,#0x18+var_18]
  0805FEE0  90F84A02          LDRB.W  R0, [R0,#(byte_2000128E - 0x20001044)]  ; XREF OUT: 0x2000128E:byte_2000128E
  0805FEE4  0128              CMP     R0, #1
  0805FEE6  08D0              BEQ     loc_805FEFA  ; XREF OUT: 0x0805FEFA:loc_805FEFA
  0805FEE8  C0F00C81          BCC.W   def_805FF4A; jumptable 0805FF4A default case, cases 29,30  ; XREF OUT: 0x08060104:def_805FF4A
  0805FEEC  0328              CMP     R0, #3
  0805FEEE  0AD0              BEQ     loc_805FF06  ; XREF OUT: 0x0805FF06:loc_805FF06
  0805FEF0  0FD3              BCC     loc_805FF12  ; XREF OUT: 0x0805FF12:loc_805FF12
  0805FEF2  0528              CMP     R0, #5
  0805FEF4  19D0              BEQ     loc_805FF2A  ; XREF OUT: 0x0805FF2A:loc_805FF2A
  0805FEF6  12D3              BCC     loc_805FF1E  ; XREF OUT: 0x0805FF1E:loc_805FF1E
  0805FEF8  04E1              B       def_805FF4A; jumptable 0805FF4A default case, cases 29,30  ; XREF OUT: 0x08060104:def_805FF4A
loc_805FEFA:
  ; XREF IN: 0x0805FEE6(Code_Near_Jump)
  0805FEFA  00AA              ADD     R2, SP, #0x18+var_18
  0805FEFC  2946              MOV     R1, R5
  0805FEFE  2046              MOV     R0, R4
  0805FF00  00F0A4FE          BL      sub_8060C4C  ; XREF OUT: 0x08060C4C:sub_8060C4C
  0805FF04  00E1              B       loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
loc_805FF06:
  ; XREF IN: 0x0805FEEE(Code_Near_Jump)
  0805FF06  00AA              ADD     R2, SP, #0x18+var_18
  0805FF08  2946              MOV     R1, R5
  0805FF0A  2046              MOV     R0, R4
  0805FF0C  00F0A9FE          BL      sub_8060C62  ; XREF OUT: 0x08060C62:sub_8060C62
  0805FF10  FAE0              B       loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
loc_805FF12:
  ; XREF IN: 0x0805FEF0(Code_Near_Jump)
  0805FF12  00AA              ADD     R2, SP, #0x18+var_18
  0805FF14  2946              MOV     R1, R5
  0805FF16  2046              MOV     R0, R4
  0805FF18  00F0AEFE          BL      sub_8060C78  ; XREF OUT: 0x08060C78:sub_8060C78
  0805FF1C  F4E0              B       loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
loc_805FF1E:
  ; XREF IN: 0x0805FEF6(Code_Near_Jump)
  0805FF1E  00AA              ADD     R2, SP, #0x18+var_18
  0805FF20  2946              MOV     R1, R5
  0805FF22  2046              MOV     R0, R4
  0805FF24  00F0B3FE          BL      sub_8060C8E  ; XREF OUT: 0x08060C8E:sub_8060C8E
  0805FF28  EEE0              B       loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
loc_805FF2A:
  ; XREF IN: 0x0805FEF4(Code_Near_Jump)
  0805FF2A  00AA              ADD     R2, SP, #0x18+var_18
  0805FF2C  2946              MOV     R1, R5
  0805FF2E  2046              MOV     R0, R4
  0805FF30  00F0C6FE          BL      sub_8060CC0  ; XREF OUT: 0x08060CC0:sub_8060CC0
  0805FF34  E8E0              B       loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
loc_805FF36:
  ; XREF IN: 0x0805FEDA(Code_Near_Jump)
  0805FF36  E0F7F5FB          BL      sub_8040724  ; XREF OUT: 0x08040724:sub_8040724
  0805FF3A  0178              LDRB    R1, [R0]
  0805FF3C  8DF80010          STRB.W  R1, [SP,#0x18+var_18]
  0805FF40  0178              LDRB    R1, [R0]
  0805FF42  491E              SUBS    R1, R1, #1; switch 32 cases
  0805FF44  1F29              CMP     R1, #0x1F
  0805FF46  00F2DD80          BHI.W   def_805FF4A; jumptable 0805FF4A default case, cases 29,30  ; XREF OUT: 0x08060104:def_805FF4A
  0805FF4A  DFE801F0          TBB.W   [PC,R1]; switch jump  ; XREF OUT: 0x0805FF6E:loc_805FF6E, 0x0805FF7C:loc_805FF7C, 0x0805FF8A:loc_805FF8A, 0x0805FF98:loc_805FF98
jpt_805FF4A:
  0805FF4E  10                DCB 0x10; jump table for switch statement
  0805FF4F  17                DCB 0x17
  0805FF50  1E                DCB 0x1E
  0805FF51  25                DCB 0x25
  0805FF52  2C                DCB 0x2C
  0805FF53  2C                DCB 0x2C
  0805FF54  33                DCB 0x33
  0805FF55  72                DCB 0x72
  0805FF56  6B                DCB 0x6B
  0805FF57  3A                DCB 0x3A
  0805FF58  41                DCB 0x41
  0805FF59  48                DCB 0x48
  0805FF5A  4F                DCB 0x4F
  0805FF5B  79                DCB 0x79
  0805FF5C  56                DCB 0x56
  0805FF5D  5D                DCB 0x5D
  0805FF5E  64                DCB 0x64
  0805FF5F  8E                DCB 0x8E
  0805FF60  95                DCB 0x95
  0805FF61  9C                DCB 0x9C
  0805FF62  80                DCB 0x80
  0805FF63  87                DCB 0x87
  0805FF64  A3                DCB 0xA3
  0805FF65  AA                DCB 0xAA
  0805FF66  BF                DCB 0xBF
  0805FF67  C6                DCB 0xC6
  0805FF68  B8                DCB 0xB8
  0805FF69  B1                DCB 0xB1
  0805FF6A  DB                DCB 0xDB
  0805FF6B  DB                DCB 0xDB
  0805FF6C  CD                DCB 0xCD
  0805FF6D  D4                DCB 0xD4
loc_805FF6E:
  ; XREF IN: 0x0805FF4A(Code_Near_Jump)
  0805FF6E  00AB              ADD     R3, SP, #0x18+var_18; jumptable 0805FF4A case 1
  0805FF70  0246              MOV     R2, R0
  0805FF72  2946              MOV     R1, R5
  0805FF74  2046              MOV     R0, R4
  0805FF76  00F0D1F8          BL      sub_806011C  ; XREF OUT: 0x0806011C:sub_806011C
  0805FF7A  C5E0              B       loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
loc_805FF7C:
  ; XREF IN: 0x0805FF4A(Code_Near_Jump)
  0805FF7C  00AB              ADD     R3, SP, #0x18+var_18; jumptable 0805FF4A case 2
  0805FF7E  0246              MOV     R2, R0
  0805FF80  2946              MOV     R1, R5
  0805FF82  2046              MOV     R0, R4
  0805FF84  00F0FCF8          BL      sub_8060180  ; XREF OUT: 0x08060180:sub_8060180
  0805FF88  BEE0              B       loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
loc_805FF8A:
  ; XREF IN: 0x0805FF4A(Code_Near_Jump)
  0805FF8A  00AB              ADD     R3, SP, #0x18+var_18; jumptable 0805FF4A case 3
  0805FF8C  0246              MOV     R2, R0
  0805FF8E  2946              MOV     R1, R5
  0805FF90  2046              MOV     R0, R4
  0805FF92  00F01FF9          BL      sub_80601D4  ; XREF OUT: 0x080601D4:sub_80601D4
  0805FF96  B7E0              B       loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
loc_805FF98:
  ; XREF IN: 0x0805FF4A(Code_Near_Jump)
  0805FF98  00AB              ADD     R3, SP, #0x18+var_18; jumptable 0805FF4A case 4
  0805FF9A  0246              MOV     R2, R0
  0805FF9C  2946              MOV     R1, R5
  0805FF9E  2046              MOV     R0, R4
  0805FFA0  00F025F9          BL      sub_80601EE  ; XREF OUT: 0x080601EE:sub_80601EE
  0805FFA4  B0E0              B       loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
loc_805FFA6:
  ; XREF IN: 0x0805FF4A(Code_Near_Jump)
  0805FFA6  00AB              ADD     R3, SP, #0x18+var_18; jumptable 0805FF4A cases 5,6
  0805FFA8  0246              MOV     R2, R0
  0805FFAA  2946              MOV     R1, R5
  0805FFAC  2046              MOV     R0, R4
  0805FFAE  00F02BF9          BL      sub_8060208  ; XREF OUT: 0x08060208:sub_8060208
  0805FFB2  A9E0              B       loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
loc_805FFB4:
  ; XREF IN: 0x0805FF4A(Code_Near_Jump)
  0805FFB4  00AB              ADD     R3, SP, #0x18+var_18; jumptable 0805FF4A case 7
  0805FFB6  0246              MOV     R2, R0
  0805FFB8  2946              MOV     R1, R5
  0805FFBA  2046              MOV     R0, R4
  0805FFBC  00F04EF9          BL      sub_806025C  ; XREF OUT: 0x0806025C:sub_806025C
  0805FFC0  A2E0              B       loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
loc_805FFC2:
  ; XREF IN: 0x0805FF4A(Code_Near_Jump)
  0805FFC2  00AB              ADD     R3, SP, #0x18+var_18; jumptable 0805FF4A case 10
  0805FFC4  0246              MOV     R2, R0
  0805FFC6  2946              MOV     R1, R5
  0805FFC8  2046              MOV     R0, R4
  0805FFCA  00F054F9          BL      sub_8060276  ; XREF OUT: 0x08060276:sub_8060276
  0805FFCE  9BE0              B       loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
loc_805FFD0:
  ; XREF IN: 0x0805FF4A(Code_Near_Jump)
  0805FFD0  00AB              ADD     R3, SP, #0x18+var_18; jumptable 0805FF4A case 11
  0805FFD2  0246              MOV     R2, R0
  0805FFD4  2946              MOV     R1, R5
  0805FFD6  2046              MOV     R0, R4
  0805FFD8  00F05AF9          BL      sub_8060290  ; XREF OUT: 0x08060290:sub_8060290
  0805FFDC  94E0              B       loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
loc_805FFDE:
  ; XREF IN: 0x0805FF4A(Code_Near_Jump)
  0805FFDE  00AB              ADD     R3, SP, #0x18+var_18; jumptable 0805FF4A case 12
  0805FFE0  0246              MOV     R2, R0
  0805FFE2  2946              MOV     R1, R5
  0805FFE4  2046              MOV     R0, R4
  0805FFE6  00F060F9          BL      sub_80602AA  ; XREF OUT: 0x080602AA:sub_80602AA
  0805FFEA  8DE0              B       loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
loc_805FFEC:
  ; XREF IN: 0x0805FF4A(Code_Near_Jump)
  0805FFEC  00AB              ADD     R3, SP, #0x18+var_18; jumptable 0805FF4A case 13
  0805FFEE  0246              MOV     R2, R0
  0805FFF0  2946              MOV     R1, R5
  0805FFF2  2046              MOV     R0, R4
  0805FFF4  00F066F9          BL      sub_80602C4  ; XREF OUT: 0x080602C4:sub_80602C4
  0805FFF8  86E0              B       loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
loc_805FFFA:
  ; XREF IN: 0x0805FF4A(Code_Near_Jump)
  0805FFFA  00AB              ADD     R3, SP, #0x18+var_18; jumptable 0805FF4A case 15
  0805FFFC  0246              MOV     R2, R0
  0805FFFE  2946              MOV     R1, R5
  08060000  2046              MOV     R0, R4
  08060002  00F06CF9          BL      sub_80602DE  ; XREF OUT: 0x080602DE:sub_80602DE
  08060006  7FE0              B       loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
loc_8060008:
  ; XREF IN: 0x0805FF4A(Code_Near_Jump)
  08060008  00AB              ADD     R3, SP, #0x18+var_18; jumptable 0805FF4A case 16
  0806000A  0246              MOV     R2, R0
  0806000C  2946              MOV     R1, R5
  0806000E  2046              MOV     R0, R4
  08060010  00F072F9          BL      sub_80602F8  ; XREF OUT: 0x080602F8:sub_80602F8
  08060014  78E0              B       loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
loc_8060016:
  ; XREF IN: 0x0805FF4A(Code_Near_Jump)
  08060016  00AB              ADD     R3, SP, #0x18+var_18; jumptable 0805FF4A case 17
  08060018  0246              MOV     R2, R0
  0806001A  2946              MOV     R1, R5
  0806001C  2046              MOV     R0, R4
  0806001E  00F08DF9          BL      sub_806033C  ; XREF OUT: 0x0806033C:sub_806033C
  08060022  71E0              B       loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
loc_8060024:
  ; XREF IN: 0x0805FF4A(Code_Near_Jump)
  08060024  00AB              ADD     R3, SP, #0x18+var_18; jumptable 0805FF4A case 9
  08060026  0246              MOV     R2, R0
  08060028  2946              MOV     R1, R5
  0806002A  2046              MOV     R0, R4
  0806002C  00F093F9          BL      sub_8060356  ; XREF OUT: 0x08060356:sub_8060356
  08060030  6AE0              B       loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
loc_8060032:
  ; XREF IN: 0x0805FF4A(Code_Near_Jump)
  08060032  00AB              ADD     R3, SP, #0x18+var_18; jumptable 0805FF4A case 8
  08060034  0246              MOV     R2, R0
  08060036  2946              MOV     R1, R5
  08060038  2046              MOV     R0, R4
  0806003A  00F099F9          BL      sub_8060370  ; XREF OUT: 0x08060370:sub_8060370
  0806003E  63E0              B       loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
loc_8060040:
  ; XREF IN: 0x0805FF4A(Code_Near_Jump)
  08060040  00AB              ADD     R3, SP, #0x18+var_18; jumptable 0805FF4A case 14
  08060042  0246              MOV     R2, R0
  08060044  2946              MOV     R1, R5
  08060046  2046              MOV     R0, R4
  08060048  00F09FF9          BL      sub_806038A  ; XREF OUT: 0x0806038A:sub_806038A
  0806004C  5CE0              B       loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
loc_806004E:
  ; XREF IN: 0x0805FF4A(Code_Near_Jump)
  0806004E  00AB              ADD     R3, SP, #0x18+var_18; jumptable 0805FF4A case 21
  08060050  0246              MOV     R2, R0
  08060052  2946              MOV     R1, R5
  08060054  2046              MOV     R0, R4
  08060056  00F0A5F9          BL      sub_80603A4  ; XREF OUT: 0x080603A4:sub_80603A4
  0806005A  55E0              B       loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
loc_806005C:
  ; XREF IN: 0x0805FF4A(Code_Near_Jump)
  0806005C  00AB              ADD     R3, SP, #0x18+var_18; jumptable 0805FF4A case 22
  0806005E  0246              MOV     R2, R0
  08060060  2946              MOV     R1, R5
  08060062  2046              MOV     R0, R4
  08060064  00F0ABF9          BL      sub_80603BE  ; XREF OUT: 0x080603BE:sub_80603BE
  08060068  4EE0              B       loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
loc_806006A:
  ; XREF IN: 0x0805FF4A(Code_Near_Jump)
  0806006A  00AB              ADD     R3, SP, #0x18+var_18; jumptable 0805FF4A case 18
  0806006C  0246              MOV     R2, R0
  0806006E  2946              MOV     R1, R5
  08060070  2046              MOV     R0, R4
  08060072  00F0B1F9          BL      sub_80603D8  ; XREF OUT: 0x080603D8:sub_80603D8
  08060076  47E0              B       loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
loc_8060078:
  ; XREF IN: 0x0805FF4A(Code_Near_Jump)
  08060078  00AB              ADD     R3, SP, #0x18+var_18; jumptable 0805FF4A case 19
  0806007A  0246              MOV     R2, R0
  0806007C  2946              MOV     R1, R5
  0806007E  2046              MOV     R0, R4
  08060080  00F0AAFA          BL      sub_80605D8  ; XREF OUT: 0x080605D8:sub_80605D8
  08060084  40E0              B       loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
loc_8060086:
  ; XREF IN: 0x0805FF4A(Code_Near_Jump)
  08060086  00AB              ADD     R3, SP, #0x18+var_18; jumptable 0805FF4A case 20
  08060088  0246              MOV     R2, R0
  0806008A  2946              MOV     R1, R5
  0806008C  2046              MOV     R0, R4
  0806008E  00F0B0FA          BL      sub_80605F2  ; XREF OUT: 0x080605F2:sub_80605F2
  08060092  39E0              B       loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
loc_8060094:
  ; XREF IN: 0x0805FF4A(Code_Near_Jump)
  08060094  00AB              ADD     R3, SP, #0x18+var_18; jumptable 0805FF4A case 23
  08060096  0246              MOV     R2, R0
  08060098  2946              MOV     R1, R5
  0806009A  2046              MOV     R0, R4
  0806009C  00F0B6FA          BL      sub_806060C  ; XREF OUT: 0x0806060C:sub_806060C
  080600A0  32E0              B       loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
loc_80600A2:
  ; XREF IN: 0x0805FF4A(Code_Near_Jump)
  080600A2  00AB              ADD     R3, SP, #0x18+var_18; jumptable 0805FF4A case 24
  080600A4  0246              MOV     R2, R0
  080600A6  2946              MOV     R1, R5
  080600A8  2046              MOV     R0, R4
  080600AA  00F0C1FA          BL      sub_8060630  ; XREF OUT: 0x08060630:sub_8060630
  080600AE  2BE0              B       loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
loc_80600B0:
  ; XREF IN: 0x0805FF4A(Code_Near_Jump)
  080600B0  00AB              ADD     R3, SP, #0x18+var_18; jumptable 0805FF4A case 28
  080600B2  0246              MOV     R2, R0
  080600B4  2946              MOV     R1, R5
  080600B6  2046              MOV     R0, R4
  080600B8  00F0C7FA          BL      sub_806064A  ; XREF OUT: 0x0806064A:sub_806064A
  080600BC  24E0              B       loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
loc_80600BE:
  ; XREF IN: 0x0805FF4A(Code_Near_Jump)
  080600BE  00AB              ADD     R3, SP, #0x18+var_18; jumptable 0805FF4A case 27
  080600C0  0246              MOV     R2, R0
  080600C2  2946              MOV     R1, R5
  080600C4  2046              MOV     R0, R4
  080600C6  00F0CDFA          BL      sub_8060664  ; XREF OUT: 0x08060664:sub_8060664
  080600CA  1DE0              B       loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
loc_80600CC:
  ; XREF IN: 0x0805FF4A(Code_Near_Jump)
  080600CC  00AB              ADD     R3, SP, #0x18+var_18; jumptable 0805FF4A case 25
  080600CE  0246              MOV     R2, R0
  080600D0  2946              MOV     R1, R5
  080600D2  2046              MOV     R0, R4
  080600D4  00F0D3FA          BL      sub_806067E  ; XREF OUT: 0x0806067E:sub_806067E
  080600D8  16E0              B       loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
loc_80600DA:
  ; XREF IN: 0x0805FF4A(Code_Near_Jump)
  080600DA  00AB              ADD     R3, SP, #0x18+var_18; jumptable 0805FF4A case 26
  080600DC  0246              MOV     R2, R0
  080600DE  2946              MOV     R1, R5
  080600E0  2046              MOV     R0, R4
  080600E2  00F0D9FA          BL      sub_8060698  ; XREF OUT: 0x08060698:sub_8060698
  080600E6  0FE0              B       loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
loc_80600E8:
  ; XREF IN: 0x0805FF4A(Code_Near_Jump)
  080600E8  00AB              ADD     R3, SP, #0x18+var_18; jumptable 0805FF4A case 31
  080600EA  0246              MOV     R2, R0
  080600EC  2946              MOV     R1, R5
  080600EE  2046              MOV     R0, R4
  080600F0  00F0F4FA          BL      sub_80606DC  ; XREF OUT: 0x080606DC:sub_80606DC
  080600F4  08E0              B       loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
loc_80600F6:
  ; XREF IN: 0x0805FF4A(Code_Near_Jump)
  080600F6  00AB              ADD     R3, SP, #0x18+var_18; jumptable 0805FF4A case 32
  080600F8  0246              MOV     R2, R0
  080600FA  2946              MOV     R1, R5
  080600FC  2046              MOV     R0, R4
  080600FE  00F0FAFA          BL      sub_80606F6  ; XREF OUT: 0x080606F6:sub_80606F6
  08060102  01E0              B       loc_8060108  ; XREF OUT: 0x08060108:loc_8060108
def_805FF4A:
  ; XREF IN: 0x0805FEB0(Code_Near_Jump), 0x0805FEE8(Code_Near_Jump), 0x0805FEF8(Code_Near_Jump), 0x0805FF46(Code_Near_Jump), 0x0805FF4A(Code_Near_Jump)
  08060104  8DF80070          STRB.W  R7, [SP,#0x18+var_18]; jumptable 0805FF4A default case, cases 29,30
loc_8060108:
  ; XREF IN: 0x0805FE84(Code_Near_Jump), 0x0805FEBC(Code_Near_Jump), 0x0805FEC8(Code_Near_Jump), 0x0805FED4(Code_Near_Jump), 0x0805FF04(Code_Near_Jump), 0x0805FF10(Code_Near_Jump), 0x0805FF1C(Code_Near_Jump), 0x0805FF28(Code_Near_Jump), ... (+30)
  08060108  9DF80000          LDRB.W  R0, [SP,#0x18+var_18]
  0806010C  3070              STRB    R0, [R6]
  0806010E  9DF80100          LDRB.W  R0, [SP,#0x18+var_17]
  08060112  7070              STRB    R0, [R6,#1]
  08060114  9DF80200          LDRB.W  R0, [SP,#0x18+var_16]
  08060118  B070              STRB    R0, [R6,#2]
  0806011A  F1BD              POP     {R0,R4-R7,PC}
