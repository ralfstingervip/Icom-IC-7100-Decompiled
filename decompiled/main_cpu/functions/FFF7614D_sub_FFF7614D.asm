; ============================================================================
; Function: sub_FFF7614D
; Address:  0xFFF7614D - 0xFFF761A6 (size=89 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF76406 (sub_FFF763C8) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF76129 (sub_FFF76129) [Code_Near_Call]
; ============================================================================

sub_FFF7614D:
  ; XREF IN: 0xFFF76406(Code_Near_Call)
  FFF7614D  6E67              pushm   r6-r7
  FFF7614F  EF27              mov.l   r2, r7
  FFF76151  EF16              mov.l   r1, r6
  FFF76153  EF21              mov.l   r2, r1
  FFF76155  EF32              mov.l   r3, r2
  FFF76157  39D2FF            bsr.w   sub_FFF76129  ; XREF OUT: 0xFFF76129:sub_FFF76129
  FFF7615A  AA75              mov.l   20h[r7], r5
  FFF7615C  711402            add     #2, r1, r4
  FFF7615F  4345              sub     r4, r5
  FFF76161  FD8853            shlr    #8, r5, r3
  FFF76164  CB65E801          mov.b   r5, 1E8h[r6]
  FFF76168  CB63E901          mov.b   r3, 1E9h[r6]
  FFF7616C  FD9053            shlr    #10h, r5, r3
  FFF7616F  6985              shlr    #18h, r5
  FFF76171  CB63EA01          mov.b   r3, 1EAh[r6]
  FFF76175  CB65EB01          mov.b   r5, 1EBh[r6]
  FFF76179  FD8845            shlr    #8, r4, r5
  FFF7617C  CB64EC01          mov.b   r4, 1ECh[r6]
  FFF76180  CB65ED01          mov.b   r5, 1EDh[r6]
  FFF76184  FD9045            shlr    #10h, r4, r5
  FFF76187  6984              shlr    #18h, r4
  FFF76189  CB65EE01          mov.b   r5, 1EEh[r6]
  FFF7618D  CB64EF01          mov.b   r4, 1EFh[r6]
  FFF76191  F86241615252      mov.l   #52526141h, [r6]
  FFF76197  F9627961417272    mov.l   #72724161h, 1E4h[r6]
  FFF7619E  F96A7FAA55        mov.l   #55AAh, 1FCh[r6]
  FFF761A3  3F6702            rtsd    #8, r6-r7
