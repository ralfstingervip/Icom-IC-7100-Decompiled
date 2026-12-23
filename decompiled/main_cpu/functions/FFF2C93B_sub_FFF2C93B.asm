; ============================================================================
; Function: sub_FFF2C93B
; Address:  0xFFF2C93B - 0xFFF2C977 (size=60 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2C90A (sub_FFF2C904) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF2C8C0 (sub_FFF2C8C0) [Code_Near_Call]
; ============================================================================

sub_FFF2C93B:
  ; XREF IN: 0xFFF2C90A(Code_Near_Call)
  FFF2C93B  7EA6              push.l  r6
  FFF2C93D  EF16              mov.l   r1, r6
  FFF2C93F  3981FF            bsr.w   sub_FFF2C8C0  ; XREF OUT: 0xFFF2C8C0:sub_FFF2C8C0
  FFF2C942  FB4255C30000      mov.l   #byte_C355, r4  ; XREF OUT: 0x0000C355:byte_C355
  FFF2C948  5B66              movu.b  r6, r6
  FFF2C94A  4B64              add     r6, r4
  FFF2C94C  5843              movu.b  [r4], r3
  FFF2C94E  6111              cmp     #1, r1
  FFF2C950  2A0A              bgt.b   loc_FFF2C95A  ; XREF OUT: 0xFFF2C95A:loc_FFF2C95A
  FFF2C952  6103              cmp     #0, r3
  FFF2C954  16                beq.s   loc_FFF2C95A  ; XREF OUT: 0xFFF2C95A:loc_FFF2C95A
  FFF2C955  7545F0            mov.l   #-10h, r5
  FFF2C958  2E1A              bra.b   loc_FFF2C972  ; XREF OUT: 0xFFF2C972:loc_FFF2C972
loc_FFF2C95A:
  ; XREF IN: 0xFFF2C950(Code_Near_Jump), 0xFFF2C954(Code_Near_Jump)
  FFF2C95A  6141              cmp     #4, r1
  FFF2C95C  2909              blt.b   loc_FFF2C965  ; XREF OUT: 0xFFF2C965:loc_FFF2C965
  FFF2C95E  7545F1            mov.l   #-0Fh, r5
  FFF2C961  6103              cmp     #0, r3
  FFF2C963  200F              beq.b   loc_FFF2C972  ; XREF OUT: 0xFFF2C972:loc_FFF2C972
loc_FFF2C965:
  ; XREF IN: 0xFFF2C95C(Code_Near_Jump)
  FFF2C965  EF35              mov.l   r3, r5
  FFF2C967  FD74D501          xor     #1, r5
  FFF2C96B  C345              mov.b   r5, [r4]
  FFF2C96D  6103              cmp     #0, r3
  FFF2C96F  FCDB50            sceq.l  r5
loc_FFF2C972:
  ; XREF IN: 0xFFF2C958(Code_Near_Jump), 0xFFF2C963(Code_Near_Jump)
  FFF2C972  EF51              mov.l   r5, r1
  FFF2C974  3F6601            rtsd    #4, r6-r6
