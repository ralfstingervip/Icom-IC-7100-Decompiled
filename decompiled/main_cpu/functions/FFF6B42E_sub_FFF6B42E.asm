; ============================================================================
; Function: sub_FFF6B42E
; Address:  0xFFF6B42E - 0xFFF6B465 (size=55 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF6B2F4 (sub_FFF6B22F) [Code_Near_Call]
;   <- 0xFFF6B51F (sub_FFF6B502) [Code_Near_Call]
;   <- 0xFFF6B53F (sub_FFF6B52F) [Code_Near_Jump]
; ============================================================================

sub_FFF6B42E:
  ; XREF IN: 0xFFF6B2F4(Code_Near_Call), 0xFFF6B51F(Code_Near_Call), 0xFFF6B53F(Code_Near_Jump)
  FFF6B42E  7EA6              push.l  r6
  FFF6B430  FB4284220000      mov.l   #byte_2284, r4  ; XREF OUT: 0x00002284:byte_2284
  FFF6B436  F84600            mov.l   #0, [r4]
  FFF6B439  FB420C210000      mov.l   #byte_210C, r4  ; XREF OUT: 0x0000210C:byte_210C
  FFF6B43F  EF16              mov.l   r1, r6
  FFF6B441  F846FF            mov.l   #-1, [r4]
  FFF6B444  6101              cmp     #0, r1
  FFF6B446  201C              beq.b   loc_FFF6B462  ; XREF OUT: 0xFFF6B462:loc_FFF6B462
  FFF6B448  FB128C220000      mov.l   #byte_228C, r1  ; XREF OUT: 0x0000228C:byte_228C
  FFF6B44E  754314            mov.l   #14h, r3
  FFF6B451  6602              mov.l   #0, r2
  FFF6B453  7F88              sstr.b
  FFF6B455  FB128D220000      mov.l   #byte_228D, r1  ; XREF OUT: 0x0000228D:byte_228D
  FFF6B45B  EF62              mov.l   r6, r2
  FFF6B45D  FB36FF            mov.l   #-1, r3
  FFF6B460  7F87              smovu
loc_FFF6B462:
  ; XREF IN: 0xFFF6B446(Code_Near_Jump)
  FFF6B462  3F6601            rtsd    #4, r6-r6
