; ============================================================================
; Function: sub_FFF46BE0
; Address:  0xFFF46BE0 - 0xFFF46C1A (size=58 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF46857 (sub_FFF466A9) [Code_Near_Call]
;   <- 0xFFF4713A (sub_FFF47120) [Code_Near_Call]
; ============================================================================

sub_FFF46BE0:
  ; XREF IN: 0xFFF46857(Code_Near_Call), 0xFFF4713A(Code_Near_Call)
  FFF46BE0  7EA6              push.l  r6
  FFF46BE2  FB4236DD0000      mov.l   #byte_DD36, r4  ; XREF OUT: 0x0000DD36:byte_DD36
  FFF46BE8  F8441F            mov.b   #1Fh, [r4]
  FFF46BEB  FB423DDD0000      mov.l   #byte_DD3D, r4  ; XREF OUT: 0x0000DD3D:byte_DD3D
  FFF46BF1  F84400            mov.b   #0, [r4]
  FFF46BF4  FB2272DB0000      mov.l   #byte_DB72, r2  ; XREF OUT: 0x0000DB72:byte_DB72
  FFF46BFA  6683              mov.l   #8, r3
  FFF46BFC  EF16              mov.l   r1, r6
  FFF46BFE  7F8F              smovf
  FFF46C00  3C682C            mov.b   #2Ch, 8[r6] ; ','
  FFF46C03  716109            add     #9, r6, r1
  FFF46C06  FB225BC30000      mov.l   #byte_C35B, r2  ; XREF OUT: 0x0000C35B:byte_C35B
  FFF46C0C  754314            mov.l   #14h, r3
  FFF46C0F  7F8F              smovf
  FFF46C11  3CED0D            mov.b   #0Dh, 1Dh[r6]
  FFF46C14  3CEE0A            mov.b   #0Ah, 1Eh[r6]
  FFF46C17  3F6601            rtsd    #4, r6-r6
