; ============================================================================
; Function: sub_FFF59FCD
; Address:  0xFFF59FCD - 0xFFF5A058 (size=139 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4B4B4 (sub_FFF4B46E) [Code_Near_Call]
;   <- 0xFFF4B541 (sub_FFF4B522) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF59FB1 (sub_FFF59FB1) [Code_Near_Call]
;   -> 0xFFF59D8B (sub_FFF59D8B) [Code_Near_Call]
;   -> 0xFFF5A179 (sub_FFF5A179) [Code_Near_Call]
;   -> 0xFFF5A0ED (sub_FFF5A0ED) [Code_Near_Call]
;   -> 0xFFF5A11B (sub_FFF5A11B) [Code_Near_Call]
;   -> 0xFFF59F3F (sub_FFF59F3F) [Code_Near_Call]
; ============================================================================

sub_FFF59FCD:
  ; XREF IN: 0xFFF4B4B4(Code_Near_Call), 0xFFF4B541(Code_Near_Call)
  FFF59FCD  6E6A              pushm   r6-r10
  FFF59FCF  B706              movu.b  arg_4[sp], r6
  FFF59FD1  EF4A              mov.l   r4, r10
  FFF59FD3  EF39              mov.l   r3, r9
  FFF59FD5  EF27              mov.l   r2, r7
  FFF59FD7  EF18              mov.l   r1, r8
  FFF59FD9  39D8FF            bsr.w   sub_FFF59FB1  ; XREF OUT: 0xFFF59FB1:sub_FFF59FB1
  FFF59FDC  4716              cmp     r1, r6
  FFF59FDE  286C              bge.b   loc_FFF5A04A  ; XREF OUT: 0xFFF5A04A:loc_FFF5A04A
  FFF59FE0  EF61              mov.l   r6, r1
  FFF59FE2  39A9FD            bsr.w   sub_FFF59D8B  ; XREF OUT: 0xFFF59D8B:sub_FFF59D8B
  FFF59FE5  6211              add     #1, r1
  FFF59FE7  5B16              movu.b  r1, r6
  FFF59FE9  6108              cmp     #0, r8
  FFF59FEB  2011              beq.b   loc_FFF59FFC  ; XREF OUT: 0xFFF59FFC:loc_FFF59FFC
  FFF59FED  6107              cmp     #0, r7
  FFF59FEF  200D              beq.b   loc_FFF59FFC  ; XREF OUT: 0xFFF59FFC:loc_FFF59FFC
  FFF59FF1  6604              mov.l   #0, r4
  FFF59FF3  EF81              mov.l   r8, r1
  FFF59FF5  EF72              mov.l   r7, r2
  FFF59FF7  EF63              mov.l   r6, r3
  FFF59FF9  398001            bsr.w   sub_FFF5A179  ; XREF OUT: 0xFFF5A179:sub_FFF5A179
loc_FFF59FFC:
  ; XREF IN: 0xFFF59FEB(Code_Near_Jump), 0xFFF59FEF(Code_Near_Jump)
  FFF59FFC  6109              cmp     #0, r9
  FFF59FFE  12                beq.s   loc_FFF5A008  ; XREF OUT: 0xFFF5A008:loc_FFF5A008
  FFF59FFF  6603              mov.l   #0, r3
  FFF5A001  EF91              mov.l   r9, r1
  FFF5A003  EF62              mov.l   r6, r2
  FFF5A005  39E800            bsr.w   sub_FFF5A0ED  ; XREF OUT: 0xFFF5A0ED:sub_FFF5A0ED
loc_FFF5A008:
  ; XREF IN: 0xFFF59FFE(Code_Near_Jump)
  FFF5A008  610A              cmp     #0, r10
  FFF5A00A  12                beq.s   loc_FFF5A014  ; XREF OUT: 0xFFF5A014:loc_FFF5A014
  FFF5A00B  6603              mov.l   #0, r3
  FFF5A00D  EFA1              mov.l   r10, r1
  FFF5A00F  EF62              mov.l   r6, r2
  FFF5A011  390A01            bsr.w   sub_FFF5A11B  ; XREF OUT: 0xFFF5A11B:sub_FFF5A11B
loc_FFF5A014:
  ; XREF IN: 0xFFF5A00A(Code_Near_Jump)
  FFF5A014  A983              mov.l   arg_0[sp], r3
  FFF5A016  6103              cmp     #0, r3
  FFF5A018  203D              beq.b   loc_FFF5A055  ; XREF OUT: 0xFFF5A055:loc_FFF5A055
  FFF5A01A  6016              sub     #1, r6
  FFF5A01C  5B66              movu.b  r6, r6
  FFF5A01E  FB4264FB0000      mov.l   #byte_FB64, r4  ; XREF OUT: 0x0000FB64:byte_FB64
  FFF5A024  FEC645            movu.b  [r6, r4], r5
  FFF5A027  6115              cmp     #1, r5
  FFF5A029  211A              bne.b   loc_FFF5A043  ; XREF OUT: 0xFFF5A043:loc_FFF5A043
  FFF5A02B  FB52CC680000      mov.l   #byte_68CC, r5  ; XREF OUT: 0x000068CC:byte_68CC
  FFF5A031  FED654            movu.w  [r6, r5], r4
  FFF5A034  FB5230690000      mov.l   #byte_6930, r5  ; XREF OUT: 0x00006930:byte_6930
  FFF5A03A  5C52              movu.w  [r5], r2
  FFF5A03C  4342              sub     r4, r2
  FFF5A03E  D332              mov.w   r2, [r3]
  FFF5A040  3F6A05            rtsd    #14h, r6-r10
loc_FFF5A043:
  ; XREF IN: 0xFFF5A029(Code_Near_Jump)
  FFF5A043  F839FFFF          mov.w   #-1, [r3]
  FFF5A047  3F6A05            rtsd    #14h, r6-r10
loc_FFF5A04A:
  ; XREF IN: 0xFFF59FDE(Code_Near_Jump)
  FFF5A04A  EF81              mov.l   r8, r1
  FFF5A04C  EF72              mov.l   r7, r2
  FFF5A04E  EF93              mov.l   r9, r3
  FFF5A050  EFA4              mov.l   r10, r4
  FFF5A052  39EDFE            bsr.w   sub_FFF59F3F  ; XREF OUT: 0xFFF59F3F:sub_FFF59F3F
loc_FFF5A055:
  ; XREF IN: 0xFFF5A018(Code_Near_Jump)
  FFF5A055  3F6A05            rtsd    #14h, r6-r10
