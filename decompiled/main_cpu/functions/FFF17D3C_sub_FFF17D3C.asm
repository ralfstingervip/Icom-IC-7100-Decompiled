; ============================================================================
; Function: sub_FFF17D3C
; Address:  0xFFF17D3C - 0xFFF17D5D (size=33 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF08BA2 (sub_FFF08AFC) [Code_Near_Call]
;   <- 0xFFF1791E (sub_FFF17882) [Code_Near_Call]
;   <- 0xFFF17C29 (sub_FFF17C27) [Code_Near_Call]
;   <- 0xFFF17EB8 (sub_FFF17E1C) [Code_Near_Call]
;   <- 0xFFF23553 (sub_FFF23553) [Code_Near_Call]
;   <- 0xFFF2900B (sub_FFF28FBC) [Code_Near_Call]
;   <- 0xFFF2E456 (sub_FFF2E41D) [Code_Near_Call]
;   <- 0xFFF3C1C8 (sub_FFF3C0ED) [Code_Near_Call]
;   <- 0xFFF3F012 (sub_FFF3EFFB) [Code_Near_Call]
;   <- 0xFFF43624 (sub_FFF4361A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF17B50 (sub_FFF17B50) [Code_Near_Call]
; ============================================================================

sub_FFF17D3C:
  ; XREF IN: 0xFFF08BA2(Code_Near_Call), 0xFFF1791E(Code_Near_Call), 0xFFF17C29(Code_Near_Call), 0xFFF17EB8(Code_Near_Call), 0xFFF23553(Code_Near_Call), 0xFFF2900B(Code_Near_Call), 0xFFF2E456(Code_Near_Call), 0xFFF3C1C8(Code_Near_Call), ... (+2)
  FFF17D3C  6040              sub     #4, sp
  FFF17D3E  FB525EA80000      mov.l   #byte_A85E, r5  ; XREF OUT: 0x0000A85E:byte_A85E
  FFF17D44  C050              mov.b   [r5], 4+var_4[sp]
  FFF17D46  F407              btst    #7, [sp].b
  FFF17D48  2013              beq.b   loc_FFF17D5B  ; XREF OUT: 0xFFF17D5B:loc_FFF17D5B
  FFF17D4A  F00F              bclr    #7, [sp].b
  FFF17D4C  F00E              bclr    #6, [sp].b
  FFF17D4E  C005              mov.b   4+var_4[sp], [r5]
  FFF17D50  3900FE            bsr.w   sub_FFF17B50  ; XREF OUT: 0xFFF17B50:sub_FFF17B50
  FFF17D53  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF17D59  F054              bset    #4, [r5].b
loc_FFF17D5B:
  ; XREF IN: 0xFFF17D48(Code_Near_Jump)
  FFF17D5B  6701              rtsd    #1
