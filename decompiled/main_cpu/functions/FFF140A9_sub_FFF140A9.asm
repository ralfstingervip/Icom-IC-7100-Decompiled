; ============================================================================
; Function: sub_FFF140A9
; Address:  0xFFF140A9 - 0xFFF140C9 (size=32 bytes, chunks=1)
; Callers (17):
;   <- 0xFFF14190 (sub_FFF140C9) [Code_Near_Jump]
;   <- 0xFFF1CDE2 (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF21A9F (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF22331 (sub_FFF222FA) [Code_Near_Call]
;   <- 0xFFF223D7 (sub_FFF2237E) [Code_Near_Call]
;   <- 0xFFF22FA3 (sub_FFF22FA3) [Code_Near_Call]
;   <- 0xFFF29017 (sub_FFF28FBC) [Code_Near_Call]
;   <- 0xFFF2A949 (sub_FFF2A90F) [Code_Near_Call]
;   <- 0xFFF2AA7B (sub_FFF2A9CC) [Code_Near_Call]
;   <- 0xFFF2AC42 (sub_FFF2AB96) [Code_Near_Call]
;   <- 0xFFF2ACA8 (sub_FFF2AC55) [Code_Near_Call]
;   <- 0xFFF2AD2A (sub_FFF2ACDD) [Code_Near_Call]
;   <- 0xFFF2AD66 (sub_FFF2AD40) [Code_Near_Call]
;   <- 0xFFF2ADCC (sub_FFF2AD84) [Code_Near_Call]
;   <- 0xFFF3C206 (sub_FFF3C0ED) [Code_Near_Call]
;   <- 0xFFF3EBDB (sub_FFF3EB9F) [Code_Near_Call]
;   <- 0xFFF42739 (sub_FFF42629) [Code_Near_Call]
; ============================================================================

sub_FFF140A9:
  ; XREF IN: 0xFFF14190(Code_Near_Jump), 0xFFF1CDE2(Code_Near_Call), 0xFFF21A9F(Code_Near_Call), 0xFFF22331(Code_Near_Call), 0xFFF223D7(Code_Near_Call), 0xFFF22FA3(Code_Near_Call), 0xFFF29017(Code_Near_Call), 0xFFF2A949(Code_Near_Call), ... (+9)
  FFF140A9  6040              sub     #4, sp
  FFF140AB  FB52988D0000      mov.l   #byte_8D98, r5  ; XREF OUT: 0x00008D98:byte_8D98
  FFF140B1  C050              mov.b   [r5], 4+var_4[sp]
  FFF140B3  F407              btst    #7, [sp].b
  FFF140B5  2012              beq.b   loc_FFF140C7  ; XREF OUT: 0xFFF140C7:loc_FFF140C7
  FFF140B7  F00F              bclr    #7, [sp].b
  FFF140B9  F00E              bclr    #6, [sp].b
  FFF140BB  C005              mov.b   4+var_4[sp], [r5]
  FFF140BD  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF140C3  F054              bset    #4, [r5].b
  FFF140C5  F056              bset    #6, [r5].b
loc_FFF140C7:
  ; XREF IN: 0xFFF140B5(Code_Near_Jump)
  FFF140C7  6701              rtsd    #1
