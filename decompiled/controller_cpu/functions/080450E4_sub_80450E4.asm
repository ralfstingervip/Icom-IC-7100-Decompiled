; ============================================================================
; Function: sub_80450E4
; Address:  0x080450E4 - 0x0804511E (size=58 bytes, chunks=1)
; Callers (1):
;   <- 0x080450B2 (sub_8045096) [Code_Near_Call]
; Callees (4):
;   -> 0x08040E72 (sub_8040E72) [Code_Near_Call]
;   -> 0x08040E86 (sub_8040E86) [Code_Near_Call]
;   -> 0x08040E7C (sub_8040E7C) [Code_Near_Call]
;   -> 0x08040C3C (sub_8040C3C) [Code_Near_Call]
; ============================================================================

sub_80450E4:
  ; XREF IN: 0x080450B2(Code_Near_Call)
  080450E4  38B5              PUSH    {R3-R5,LR}
  080450E6  0024              MOVS    R4, #0
  080450E8  FBF7C3FE          BL      sub_8040E72  ; XREF OUT: 0x08040E72:sub_8040E72
  080450EC  0128              CMP     R0, #1
  080450EE  14D1              BNE     loc_804511A  ; XREF OUT: 0x0804511A:loc_804511A
  080450F0  FBF7C9FE          BL      sub_8040E86  ; XREF OUT: 0x08040E86:sub_8040E86
  080450F4  0546              MOV     R5, R0
  080450F6  0020              MOVS    R0, #0
  080450F8  FBF7C0FE          BL      sub_8040E7C  ; XREF OUT: 0x08040E7C:sub_8040E7C
  080450FC  6DB9              CBNZ    R5, loc_804511A  ; XREF OUT: 0x0804511A:loc_804511A
  080450FE  0848              LDR     R0, =dword_20013440  ; XREF OUT: 0x08045120:off_8045120, 0x20013440:dword_20013440
  08045100  0178              LDRB    R1, [R0]  ; XREF OUT: 0x20013440:dword_20013440
  08045102  51B9              CBNZ    R1, loc_804511A  ; XREF OUT: 0x0804511A:loc_804511A
  08045104  C178              LDRB    R1, [R0,#(dword_20013440+3 - 0x20013440)]  ; XREF OUT: 0x20013443
  08045106  41B9              CBNZ    R1, loc_804511A  ; XREF OUT: 0x0804511A:loc_804511A
  08045108  4179              LDRB    R1, [R0,#(word_20013444+1 - 0x20013440)]  ; XREF OUT: 0x20013445
  0804510A  31B9              CBNZ    R1, loc_804511A  ; XREF OUT: 0x0804511A:loc_804511A
  0804510C  C079              LDRB    R0, [R0,#(byte_20013447 - 0x20013440)]  ; XREF OUT: 0x20013447:byte_20013447
  0804510E  0128              CMP     R0, #1
  08045110  03D1              BNE     loc_804511A  ; XREF OUT: 0x0804511A:loc_804511A
  08045112  0020              MOVS    R0, #0
  08045114  FBF792FD          BL      sub_8040C3C  ; XREF OUT: 0x08040C3C:sub_8040C3C
  08045118  0446              MOV     R4, R0
loc_804511A:
  ; XREF IN: 0x080450EE(Code_Near_Jump), 0x080450FC(Code_Near_Jump), 0x08045102(Code_Near_Jump), 0x08045106(Code_Near_Jump), 0x0804510A(Code_Near_Jump), 0x08045110(Code_Near_Jump)
  0804511A  2046              MOV     R0, R4
  0804511C  32BD              POP     {R1,R4,R5,PC}
