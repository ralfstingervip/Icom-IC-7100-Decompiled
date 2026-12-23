; ============================================================================
; Function: sub_803340E
; Address:  0x0803340E - 0x0803343A (size=44 bytes, chunks=1)
; Callers (6):
;   <- 0x080315D4 (sub_8031584) [Code_Near_Call]
;   <- 0x08032E38 (sub_8032DC8) [Code_Near_Call]
;   <- 0x0803359A (sub_8033536) [Code_Near_Call]
;   <- 0x08040A6C (sub_80409A8) [Code_Near_Call]
;   <- 0x08040C18 (sub_8040BD8) [Code_Near_Call]
;   <- 0x08066D2A (sub_8066C8C) [Code_Near_Call]
; Callees (2):
;   -> 0x08040C3C (sub_8040C3C) [Code_Near_Call]
;   -> 0x08040E8C (sub_8040E8C) [Code_Near_Call]
; ============================================================================

sub_803340E:
  ; XREF IN: 0x080315D4(Code_Near_Call), 0x08032E38(Code_Near_Call), 0x0803359A(Code_Near_Call), 0x08040A6C(Code_Near_Call), 0x08040C18(Code_Near_Call), 0x08066D2A(Code_Near_Call)
  0803340E  10B5              PUSH    {R4,LR}
  08033410  0446              MOV     R4, R0
  08033412  0F48              LDR     R0, =dword_20013440  ; XREF OUT: 0x08033450:off_8033450, 0x20013440:dword_20013440
  08033414  0168              LDR     R1, [R0]  ; XREF OUT: 0x20013440:dword_20013440
  08033416  49B9              CBNZ    R1, loc_803342C  ; XREF OUT: 0x0803342C:loc_803342C
  08033418  8188              LDRH    R1, [R0,#(word_20013444 - 0x20013440)]  ; XREF OUT: 0x20013444:word_20013444
  0803341A  39B9              CBNZ    R1, loc_803342C  ; XREF OUT: 0x0803342C:loc_803342C
  0803341C  C179              LDRB    R1, [R0,#(byte_20013447 - 0x20013440)]  ; XREF OUT: 0x20013447:byte_20013447
  0803341E  0129              CMP     R1, #1
  08033420  04D1              BNE     loc_803342C  ; XREF OUT: 0x0803342C:loc_803342C
  08033422  2046              MOV     R0, R4
  08033424  0DF00AFC          BL      sub_8040C3C  ; XREF OUT: 0x08040C3C:sub_8040C3C
  08033428  0446              MOV     R4, R0
  0803342A  04E0              B       loc_8033436  ; XREF OUT: 0x08033436:loc_8033436
loc_803342C:
  ; XREF IN: 0x08033416(Code_Near_Jump), 0x0803341A(Code_Near_Jump), 0x08033420(Code_Near_Jump)
  0803342C  0079              LDRB    R0, [R0,#(word_20013444 - 0x20013440)]  ; XREF OUT: 0x20013444:word_20013444
  0803342E  00F0FE00          AND.W   R0, R0, #0xFE
  08033432  0DF02BFD          BL      sub_8040E8C  ; XREF OUT: 0x08040E8C:sub_8040E8C
loc_8033436:
  ; XREF IN: 0x0803342A(Code_Near_Jump)
  08033436  2046              MOV     R0, R4
  08033438  10BD              POP     {R4,PC}
