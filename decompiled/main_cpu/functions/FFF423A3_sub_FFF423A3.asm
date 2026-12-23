; ============================================================================
; Function: sub_FFF423A3
; Address:  0xFFF423A3 - 0xFFF423C3 (size=32 bytes, chunks=1)
; Callers (15):
;   <- 0xFFF0792D (sub_FFF07847) [Code_Near_Call]
;   <- 0xFFF07C30 (sub_FFF07C12) [Code_Near_Call]
;   <- 0xFFF08039 (sub_FFF0801F) [Code_Near_Call]
;   <- 0xFFF09D83 (sub_FFF09D0F) [Code_Near_Call]
;   <- 0xFFF09DFA (sub_FFF09D8E) [Code_Near_Call]
;   <- 0xFFF1C92C (sub_FFF1C924) [Code_Near_Call]
;   <- 0xFFF21A93 (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF3C269 (sub_FFF3C0ED) [Code_Near_Call]
;   <- 0xFFF41B5A (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF4228C (sub_FFF4228C) [Code_Near_Call]
;   <- 0xFFF422A2 (sub_FFF422A2) [Code_Near_Call]
;   <- 0xFFF422C0 (sub_FFF422C0) [Code_Near_Call]
;   <- 0xFFF42327 (sub_FFF42300) [Code_Near_Call]
;   <- 0xFFF4249B (sub_FFF423C3) [Code_Near_Call]
;   <- 0xFFF4272D (sub_FFF42629) [Code_Near_Call]
; ============================================================================

sub_FFF423A3:
  ; XREF IN: 0xFFF0792D(Code_Near_Call), 0xFFF07C30(Code_Near_Call), 0xFFF08039(Code_Near_Call), 0xFFF09D83(Code_Near_Call), 0xFFF09DFA(Code_Near_Call), 0xFFF1C92C(Code_Near_Call), 0xFFF21A93(Code_Near_Call), 0xFFF3C269(Code_Near_Call), ... (+7)
  FFF423A3  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF423A9  6601              mov.l   #0, r1
  FFF423AB  F55232            btst    #2, 32h[r5].b
  FFF423AE  2014              beq.b   loc_FFF423C2  ; XREF OUT: 0xFFF423C2:loc_FFF423C2
  FFF423B0  FB42ABD50000      mov.l   #byte_D5AB, r4  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF423B6  F15A32            bclr    #2, 32h[r5].b
  FFF423B9  5845              movu.b  [r4], r5
  FFF423BB  6611              mov.l   #1, r1
  FFF423BD  753570            or      #70h, r5 ; 'p'
  FFF423C0  C345              mov.b   r5, [r4]
loc_FFF423C2:
  ; XREF IN: 0xFFF423AE(Code_Near_Jump)
  FFF423C2  02                rts
