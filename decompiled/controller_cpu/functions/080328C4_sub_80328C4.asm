; ============================================================================
; Function: sub_80328C4
; Address:  0x080328C4 - 0x08032918 (size=84 bytes, chunks=1)
; Callers (1):
;   <- 0x08064C06 (sub_8064C00) [Code_Near_Call]
; Callees (2):
;   -> 0x08033924 (sub_8033924) [Code_Near_Call]
;   -> 0x08001A00 (sub_8001A00) [Code_Near_Call]
; ============================================================================

sub_80328C4:
  ; XREF IN: 0x08064C06(Code_Near_Call)
  080328C4  80B5              PUSH    {R7,LR}
  080328C6  DFF87804          LDR.W   R0, =byte_20001F84  ; XREF OUT: 0x08032D40:off_8032D40, 0x20001F84:byte_20001F84
  080328CA  0021              MOVS    R1, #0
  080328CC  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001F84:byte_20001F84
  080328CE  DFF87414          LDR.W   R1, =byte_20001F26  ; XREF OUT: 0x08032D44:off_8032D44, 0x20001F26:byte_20001F26
  080328D2  0022              MOVS    R2, #0
  080328D4  8A80              STRH    R2, [R1,#(word_20001F2A - 0x20001F26)]  ; XREF OUT: 0x20001F2A:word_20001F2A
  080328D6  0A70              STRB    R2, [R1]  ; XREF OUT: 0x20001F26:byte_20001F26
  080328D8  0270              STRB    R2, [R0]  ; XREF OUT: 0x20001F84:byte_20001F84
  080328DA  2720              MOVS    R0, #0x27 ; '''
  080328DC  8DF80000          STRB.W  R0, [SP,#8+var_8]
  080328E0  0120              MOVS    R0, #1
  080328E2  8DF80100          STRB.W  R0, [SP,#8+var_7]
  080328E6  8DF80200          STRB.W  R0, [SP,#8+var_6]
  080328EA  8DF80300          STRB.W  R0, [SP,#8+var_5]
  080328EE  00A8              ADD     R0, SP, #8+var_8
  080328F0  01F018F8          BL      sub_8033924  ; XREF OUT: 0x08033924:sub_8033924
  080328F4  0122              MOVS    R2, #1
  080328F6  40F22551          MOVW    R1, #0x525
  080328FA  DFF84C04          LDR.W   R0, =USART3_SR  ; XREF OUT: 0x08032D48:off_8032D48, 0x40004800:USART3_SR
  080328FE  CFF77FF8          BL      sub_8001A00  ; XREF OUT: 0x08001A00:sub_8001A00
  08032902  DFF84804          LDR.W   R0, =word_20001F88  ; XREF OUT: 0x08032D4C:off_8032D4C, 0x20001F88:word_20001F88
  08032906  0021              MOVS    R1, #0
  08032908  C170              STRB    R1, [R0,#(word_20001F8A+1 - 0x20001F88)]  ; XREF OUT: 0x20001F8B
  0803290A  DFF84404          LDR.W   R0, =byte_20001FB0  ; XREF OUT: 0x08032D50:off_8032D50, 0x20001FB0:byte_20001FB0
  0803290E  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001FB0:byte_20001FB0
  08032910  DFF84004          LDR.W   R0, =byte_20001FB1  ; XREF OUT: 0x08032D54:off_8032D54, 0x20001FB1:byte_20001FB1
  08032914  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001FB1:byte_20001FB1
  08032916  01BD              POP     {R0,PC}
