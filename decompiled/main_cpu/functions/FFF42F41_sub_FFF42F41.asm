; ============================================================================
; Function: sub_FFF42F41
; Address:  0xFFF42F41 - 0xFFF42F64 (size=35 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF05FA5 (sub_FFF05F65) [Code_Near_Call]
;   <- 0xFFF060D6 (sub_FFF06096) [Code_Near_Call]
;   <- 0xFFF067DD (sub_FFF067C5) [Code_Near_Call]
;   <- 0xFFF1BD7B (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF42F41:
  ; XREF IN: 0xFFF05FA5(Code_Near_Call), 0xFFF060D6(Code_Near_Call), 0xFFF067DD(Code_Near_Call), 0xFFF1BD7B(Code_Near_Call)
  FFF42F41  6605              mov.l   #0, r5
  FFF42F43  FB42E1DA0000      mov.l   #byte_DAE1, r4  ; XREF OUT: 0x0000DAE1:byte_DAE1
  FFF42F49  C345              mov.b   r5, [r4]
  FFF42F4B  FB42E2DA0000      mov.l   #byte_DAE2, r4  ; XREF OUT: 0x0000DAE2:byte_DAE2
  FFF42F51  C345              mov.b   r5, [r4]
  FFF42F53  FB42E0DA0000      mov.l   #byte_DAE0, r4  ; XREF OUT: 0x0000DAE0:byte_DAE0
  FFF42F59  C345              mov.b   r5, [r4]
  FFF42F5B  FB42E3DA0000      mov.l   #byte_DAE3, r4  ; XREF OUT: 0x0000DAE3:byte_DAE3
  FFF42F61  C345              mov.b   r5, [r4]
  FFF42F63  02                rts
