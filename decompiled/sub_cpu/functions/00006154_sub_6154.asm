; ============================================================================
; Function: sub_6154
; Address:  0x00006154 - 0x0000617E (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0x000057B6 (sub_5738) [Code_Near_Call]
; Callees (1):
;   -> 0x000060EC (sub_60EC) [Code_Near_Call]
; ============================================================================

sub_6154:
  ; XREF IN: 0x000057B6(Code_Near_Call)
  00006154  1F81              cmp.l   er0, er1
  00006156  4724              beq     locret_617C:8  ; XREF OUT: 0x0000617C:locret_617C
  00006158  01006DF2          push.l  er2
  0000615C  01006F720008      mov.l   @(4+arg_0:16,sp), er2
  00006162  4714              beq     loc_6178:8  ; XREF OUT: 0x00006178:loc_6178
  00006164  01006DF2          push.l  er2
  00006168  0F82              mov.l   er0, er2
  0000616A  0F90              mov.l   er1, er0
  0000616C  0FA1              mov.l   er2, er1
  0000616E  01006D72          pop.l   er2
  00006172  5E0060EC          jsr     sub_60EC:24  ; XREF OUT: 0x000060EC:sub_60EC
  00006176  0F90              mov.l   er1, er0
loc_6178:
  ; XREF IN: 0x00006162(Code_Near_Jump)
  00006178  01006D72          pop.l   er2
locret_617C:
  ; XREF IN: 0x00006156(Code_Near_Jump)
  0000617C  5470              rts
