; ============================================================================
; Function: sub_FFF40B48
; Address:  0xFFF40B48 - 0xFFF40B62 (size=26 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF40CA0 (sub_FFF40C00) [Code_Near_Call]
;   <- 0xFFF40CB9 (sub_FFF40C00) [Code_Near_Call]
; ============================================================================

sub_FFF40B48:
  ; XREF IN: 0xFFF40CA0(Code_Near_Call), 0xFFF40CB9(Code_Near_Call)
  FFF40B48  FB22340A0000      mov.l   #byte_A34, r2  ; XREF OUT: 0x00000A34:byte_A34
  FFF40B4E  59245F            movu.b  5Fh[r2], r4
  FFF40B51  5923BD            movu.b  0BDh[r2], r3
  FFF40B54  712557            add     #57h, r2, r5 ; 'W'
  FFF40B57  FE0453            mov.b   r3, [r4, r5]
  FFF40B5A  6214              add     #1, r4
  FFF40B5C  6474              and     #7, r4
  FFF40B5E  C7245F            mov.b   r4, 5Fh[r2]
  FFF40B61  02                rts
