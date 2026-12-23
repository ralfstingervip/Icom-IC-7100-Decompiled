; ============================================================================
; Function: sub_FFF76A6C
; Address:  0xFFF76A6C - 0xFFF76A90 (size=36 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF76ADE (sub_FFF76A90) [Code_Near_Call]
; ============================================================================

sub_FFF76A6C:
  ; XREF IN: 0xFFF76A77(Code_Near_Call), 0xFFF76ADE(Code_Near_Call)
  FFF76A6C  7EA6              push.l  r6
  FFF76A6E  EF16              mov.l   r1, r6
  FFF76A70  2E19              bra.b   loc_FFF76A89  ; XREF OUT: 0xFFF76A89:loc_FFF76A89
loc_FFF76A72:
  ; XREF IN: 0xFFF76A8B(Code_Near_Jump)
  FFF76A72  A9E1              mov.l   18h[r6], r1
  FFF76A74  6101              cmp     #0, r1
  FFF76A76  14                beq.s   loc_FFF76A7A  ; XREF OUT: 0xFFF76A7A:loc_FFF76A7A
  FFF76A77  39F5FF            bsr.w   sub_FFF76A6C  ; XREF OUT: 0xFFF76A6C:sub_FFF76A6C
loc_FFF76A7A:
  ; XREF IN: 0xFFF76A76(Code_Near_Jump)
  FFF76A7A  A965              mov.l   10h[r6], r5
  FFF76A7C  FB2E008000        mov.l   #byte_8000, r2  ; XREF OUT: 0x00008000:byte_8000
  FFF76A81  A8D4              mov.l   8[r5], r4
  FFF76A83  EF61              mov.l   r6, r1
  FFF76A85  7F14              jsr     r4
  FFF76A87  A9EE              mov.l   1Ch[r6], r6
loc_FFF76A89:
  ; XREF IN: 0xFFF76A70(Code_Near_Jump)
  FFF76A89  6106              cmp     #0, r6
  FFF76A8B  21E7              bne.b   loc_FFF76A72  ; XREF OUT: 0xFFF76A72:loc_FFF76A72
  FFF76A8D  3F6601            rtsd    #4, r6-r6
