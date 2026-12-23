; ============================================================================
; Function: sub_FFF61A7F
; Address:  0xFFF61A7F - 0xFFF61B27 (size=168 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF61BFF (sub_FFF61B27) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF61746 (sub_FFF61746) [Code_Near_Call]
;   -> 0xFFF618E4 (sub_FFF618E4) [Code_Near_Call]
; ============================================================================

sub_FFF61A7F:
  ; XREF IN: 0xFFF61BFF(Code_Near_Call)
  FFF61A7F  6E69              pushm   r6-r9
  FFF61A81  6609              mov.l   #0, r9
  FFF61A83  FF0599            sub     r9, r9, r5
  FFF61A86  EF27              mov.l   r2, r7
  FFF61A88  5B52              movu.b  r5, r2
  FFF61A8A  EF18              mov.l   r1, r8
  FFF61A8C  4B12              add     r1, r2
  FFF61A8E  717129            add     #29h, r7, r1 ; ')'
  FFF61A91  39B5FC            bsr.w   sub_FFF61746  ; XREF OUT: 0xFFF61746:sub_FFF61746
  FFF61A94  719519            add     #19h, r9, r5
  FFF61A97  4395              sub     r9, r5
  FFF61A99  5B52              movu.b  r5, r2
  FFF61A9B  C77941            mov.b   r9, 41h[r7]
  FFF61A9E  4B82              add     r8, r2
  FFF61AA0  717142            add     #42h, r7, r1 ; 'B'
  FFF61AA3  3941FE            bsr.w   sub_FFF618E4  ; XREF OUT: 0xFFF618E4:sub_FFF618E4
  FFF61AA6  719523            add     #23h, r9, r5 ; '#'
  FFF61AA9  4395              sub     r9, r5
  FFF61AAB  5B52              movu.b  r5, r2
  FFF61AAD  C7794B            mov.b   r9, 4Bh[r7]
  FFF61AB0  71714C            add     #4Ch, r7, r1 ; 'L'
  FFF61AB3  4B82              add     r8, r2
  FFF61AB5  6693              mov.l   #9, r3
  FFF61AB7  FF2613            add     r1, r3, r6
  FFF61ABA  7F87              smovu
  FFF61ABC  EF92              mov.l   r9, r2
  FFF61ABE  FF0136            sub     r3, r6, r1
  FFF61AC1  7F88              sstr.b
  FFF61AC3  71952C            add     #2Ch, r9, r5 ; ','
  FFF61AC6  4395              sub     r9, r5
  FFF61AC8  5B52              movu.b  r5, r2
  FFF61ACA  C77954            mov.b   r9, 54h[r7]
  FFF61ACD  717155            add     #55h, r7, r1 ; 'U'
  FFF61AD0  4B82              add     r8, r2
  FFF61AD2  6693              mov.l   #9, r3
  FFF61AD4  FF2613            add     r1, r3, r6
  FFF61AD7  7F87              smovu
  FFF61AD9  EF92              mov.l   r9, r2
  FFF61ADB  FF0136            sub     r3, r6, r1
  FFF61ADE  7F88              sstr.b
  FFF61AE0  719535            add     #35h, r9, r5 ; '5'
  FFF61AE3  4395              sub     r9, r5
  FFF61AE5  5B52              movu.b  r5, r2
  FFF61AE7  C7795D            mov.b   r9, 5Dh[r7]
  FFF61AEA  71715E            add     #5Eh, r7, r1 ; '^'
  FFF61AED  4B82              add     r8, r2
  FFF61AEF  6663              mov.l   #6, r3
  FFF61AF1  FF2613            add     r1, r3, r6
  FFF61AF4  7F87              smovu
  FFF61AF6  EF92              mov.l   r9, r2
  FFF61AF8  FF0136            sub     r3, r6, r1
  FFF61AFB  7F88              sstr.b
  FFF61AFD  71953B            add     #3Bh, r9, r5 ; ';'
  FFF61B00  4395              sub     r9, r5
  FFF61B02  5B52              movu.b  r5, r2
  FFF61B04  C77963            mov.b   r9, 63h[r7]
  FFF61B07  4B82              add     r8, r2
  FFF61B09  717164            add     #64h, r7, r1 ; 'd'
  FFF61B0C  393AFC            bsr.w   sub_FFF61746  ; XREF OUT: 0xFFF61746:sub_FFF61746
  FFF61B0F  719554            add     #54h, r9, r5 ; 'T'
  FFF61B12  4395              sub     r9, r5
  FFF61B14  5B52              movu.b  r5, r2
  FFF61B16  C7797C            mov.b   r9, 7Ch[r7]
  FFF61B19  4B82              add     r8, r2
  FFF61B1B  71717D            add     #7Dh, r7, r1 ; '}'
  FFF61B1E  39C6FD            bsr.w   sub_FFF618E4  ; XREF OUT: 0xFFF618E4:sub_FFF618E4
  FFF61B21  C77986            mov.b   r9, 86h[r7]
  FFF61B24  3F6904            rtsd    #10h, r6-r9
