; ============================================================================
; Function: sub_FFF76129
; Address:  0xFFF76129 - 0xFFF7614D (size=36 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF76157 (sub_FFF7614D) [Code_Near_Call]
;   <- 0xFFF7623B (sub_FFF761A6) [Code_Near_Call]
;   <- 0xFFF76381 (sub_FFF762B6) [Code_Near_Call]
; ============================================================================

sub_FFF76129:
  ; XREF IN: 0xFFF76157(Code_Near_Call), 0xFFF7623B(Code_Near_Call), 0xFFF76381(Code_Near_Call)
  FFF76129  6603              mov.l   #0, r3
  FFF7612B  A89D              mov.l   0Ch[r1], r5
  FFF7612D  661F              mov.l   #1, r15
  FFF7612F  0B                bra.s   loc_FFF76132  ; XREF OUT: 0xFFF76132:loc_FFF76132
loc_FFF76130:
  ; XREF IN: 0xFFF76139(Code_Near_Jump)
  FFF76130  6213              add     #1, r3
loc_FFF76132:
  ; XREF IN: 0xFFF7612F(Code_Near_Jump)
  FFF76132  EFF4              mov.l   r15, r4
  FFF76134  FD6234            shll    r3, r4
  FFF76137  4745              cmp     r4, r5
  FFF76139  21F7              bne.b   loc_FFF76130  ; XREF OUT: 0xFFF76130:loc_FFF76130
  FFF7613B  A915              mov.l   10h[r1], r5
  FFF7613D  4B23              add     r2, r3
  FFF7613F  6C55              shll    #5, r5
  FFF76141  FD623F            shll    r3, r15
  FFF76144  FF215F            add     r5, r15, r1
  FFF76147  6011              sub     #1, r1
  FFF76149  FD6031            shlr    r3, r1
  FFF7614C  02                rts
