; ============================================================================
; Function: sub_FFF3EADF
; Address:  0xFFF3EADF - 0xFFF3EB0E (size=47 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF2AA67 (sub_FFF2A9CC) [Code_Near_Call]
;   <- 0xFFF2AAA9 (sub_FFF2A9CC) [Code_Near_Call]
;   <- 0xFFF3EAAE (sub_FFF3EA31) [Code_Near_Call]
;   <- 0xFFF3EB42 (sub_FFF3EB0E) [Code_Near_Jump]
;   <- 0xFFF3EB7F (sub_FFF3EB45) [Code_Near_Jump]
;   <- 0xFFF3EC74 (sub_FFF3EC46) [Code_Near_Call]
; ============================================================================

sub_FFF3EADF:
  ; XREF IN: 0xFFF2AA67(Code_Near_Call), 0xFFF2AAA9(Code_Near_Call), 0xFFF3EAAE(Code_Near_Call), 0xFFF3EB42(Code_Near_Jump), 0xFFF3EB7F(Code_Near_Jump), 0xFFF3EC74(Code_Near_Call)
  FFF3EADF  7EA6              push.l  r6
  FFF3EAE1  EF16              mov.l   r1, r6
  FFF3EAE3  FB22BED30000      mov.l   #byte_D3BE, r2  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3EAE9  FB120BD40000      mov.l   #byte_D40B, r1  ; XREF OUT: 0x0000D40B:byte_D40B
  FFF3EAEF  754349            mov.l   #49h, r3 ; 'I'
  FFF3EAF2  7F8F              smovf
  FFF3EAF4  5B66              movu.b  r6, r6
  FFF3EAF6  6106              cmp     #0, r6
  FFF3EAF8  2013              beq.b   loc_FFF3EB0B  ; XREF OUT: 0xFFF3EB0B:loc_FFF3EB0B
  FFF3EAFA  FB12BBBD0000      mov.l   #byte_BDBB, r1  ; XREF OUT: 0x0000BDBB:byte_BDBB
  FFF3EB00  FB22A3BD0000      mov.l   #byte_BDA3, r2  ; XREF OUT: 0x0000BDA3:byte_BDA3
  FFF3EB06  754318            mov.l   #18h, r3
  FFF3EB09  7F8F              smovf
loc_FFF3EB0B:
  ; XREF IN: 0xFFF3EAF8(Code_Near_Jump)
  FFF3EB0B  3F6601            rtsd    #4, r6-r6
