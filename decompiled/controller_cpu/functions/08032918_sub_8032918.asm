; ============================================================================
; Function: sub_8032918
; Address:  0x08032918 - 0x08032960 (size=72 bytes, chunks=1)
; Callers (1):
;   <- 0x08064C20 (sub_8064C00) [Code_Near_Jump]
; Callees (1):
;   -> 0x08032960 (sub_8032960) [Code_Near_Call]
; ============================================================================

sub_8032918:
  ; XREF IN: 0x08064C20(Code_Near_Jump)
  08032918  38B5              PUSH    {R3-R5,LR}
  0803291A  72B6              CPSID   I
  0803291C  DFF82044          LDR.W   R4, =byte_20001F84  ; XREF OUT: 0x08032D40:off_8032D40, 0x20001F84:byte_20001F84
  08032920  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001F84:byte_20001F84
  08032922  40F04000          ORR.W   R0, R0, #0x40 ; '@'
  08032926  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F84:byte_20001F84
  08032928  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001F84:byte_20001F84
  0803292A  40F01000          ORR.W   R0, R0, #0x10
  0803292E  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F84:byte_20001F84
  08032930  62B6              CPSIE   I
  08032932  DFF81854          LDR.W   R5, =word_20001F88  ; XREF OUT: 0x08032D4C:off_8032D4C, 0x20001F88:word_20001F88
  08032936  0020              MOVS    R0, #0
  08032938  6870              STRB    R0, [R5,#(word_20001F88+1 - 0x20001F88)]  ; XREF OUT: 0x20001F89
  0803293A  DFF81C04          LDR.W   R0, =word_20001F10  ; XREF OUT: 0x08032D58:off_8032D58, 0x20001F10:word_20001F10
  0803293E  0521              MOVS    R1, #5
  08032940  4170              STRB    R1, [R0,#(word_20001F10+1 - 0x20001F10)]  ; XREF OUT: 0x20001F11
loc_8032942:
  ; XREF IN: 0x08032950(Code_Near_Jump)
  08032942  00F00DF8          BL      sub_8032960  ; XREF OUT: 0x08032960:sub_8032960
  08032946  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001F84:byte_20001F84
  08032948  4006              LSLS    R0, R0, #0x19
  0803294A  08D5              BPL     locret_803295E  ; XREF OUT: 0x0803295E:locret_803295E
  0803294C  6878              LDRB    R0, [R5,#(word_20001F88+1 - 0x20001F88)]  ; XREF OUT: 0x20001F89
  0803294E  4B28              CMP     R0, #0x4B ; 'K'
  08032950  F7D3              BCC     loc_8032942  ; XREF OUT: 0x08032942:loc_8032942
  08032952  72B6              CPSID   I
  08032954  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001F84:byte_20001F84
  08032956  00F0BF00          AND.W   R0, R0, #0xBF
  0803295A  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F84:byte_20001F84
  0803295C  62B6              CPSIE   I
locret_803295E:
  ; XREF IN: 0x0803294A(Code_Near_Jump)
  0803295E  31BD              POP     {R0,R4,R5,PC}
