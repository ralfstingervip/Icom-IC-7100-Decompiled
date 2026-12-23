; ============================================================================
; Function: sub_FFF77FD0
; Address:  0xFFF77FD0 - 0xFFF7804D (size=125 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF78476 (sub_FFF78395) [Code_Near_Call]
;   <- 0xFFF787C0 (sub_FFF78782) [Code_Near_Call]
; ============================================================================

sub_FFF77FD0:
  ; XREF IN: 0xFFF78476(Code_Near_Call), 0xFFF787C0(Code_Near_Call)
  FFF77FD0  6E6D              pushm   r6-r13
  FFF77FD2  EC28              mov.l   [r2], r8
  FFF77FD4  660B              mov.l   #0, r11
  FFF77FD6  EF3D              mov.l   r3, r13
  FFF77FD8  EF2C              mov.l   r2, r12
  FFF77FDA  EF17              mov.l   r1, r7
  FFF77FDC  EF81              mov.l   r8, r1
  FFF77FDE  EFB2              mov.l   r11, r2
  FFF77FE0  FB36FF            mov.l   #-1, r3
  FFF77FE3  EFBA              mov.l   r11, r10
  FFF77FE5  7F80              suntil.b
  FFF77FE7  FB66FE            mov.l   #-2, r6
  FFF77FEA  4336              sub     r3, r6
  FFF77FEC  2E51              bra.b   loc_FFF7803D  ; XREF OUT: 0xFFF7803D:loc_FFF7803D
loc_FFF77FEE:
  ; XREF IN: 0xFFF7803F(Code_Near_Jump)
  FFF77FEE  DD7903            mov.w   6[r7], r9
  FFF77FF1  4769              cmp     r6, r9
  FFF77FF3  2A4E              bgt.b   loc_FFF78041  ; XREF OUT: 0xFFF78041:loc_FFF78041
  FFF77FF5  717124            add     #24h, r7, r1 ; '$'
  FFF77FF8  EF93              mov.l   r9, r3
  FFF77FFA  6109              cmp     #0, r9
  FFF77FFC  1D                bne.s   loc_FFF78001  ; XREF OUT: 0xFFF78001:loc_FFF78001
  FFF77FFD  6604              mov.l   #0, r4
  FFF77FFF  2E0E              bra.b   loc_FFF7800D  ; XREF OUT: 0xFFF7800D:loc_FFF7800D
loc_FFF78001:
  ; XREF IN: 0xFFF77FFC(Code_Near_Jump)
  FFF78001  EF82              mov.l   r8, r2
  FFF78003  7F83              scmpu
  FFF78005  FCDB42            scgeu.l r4
  FFF78008  FCDB55            scleu.l r5
  FFF7800B  4354              sub     r5, r4
loc_FFF7800D:
  ; XREF IN: 0xFFF77FFF(Code_Near_Jump)
  FFF7800D  6104              cmp     #0, r4
  FFF7800F  212A              bne.b   loc_FFF78039  ; XREF OUT: 0xFFF78039:loc_FFF78039
  FFF78011  AB7D              mov.l   34h[r7], r5
  FFF78013  6105              cmp     #0, r5
  FFF78015  2011              beq.b   loc_FFF78026  ; XREF OUT: 0xFFF78026:loc_FFF78026
  FFF78017  FEC985            movu.b  [r9, r8], r5
  FFF7801A  6105              cmp     #0, r5
  FFF7801C  12                beq.s   loc_FFF78026  ; XREF OUT: 0xFFF78026:loc_FFF78026
  FFF7801D  75552F            cmp     #2Fh, r5 ; '/'
  FFF78020  16                beq.s   loc_FFF78026  ; XREF OUT: 0xFFF78026:loc_FFF78026
  FFF78021  75555C            cmp     #5Ch, r5 ; '\'
  FFF78024  2115              bne.b   loc_FFF78039  ; XREF OUT: 0xFFF78039:loc_FFF78039
loc_FFF78026:
  ; XREF IN: 0xFFF78015(Code_Near_Jump), 0xFFF7801C(Code_Near_Jump), 0xFFF78020(Code_Near_Jump)
  FFF78026  EF7A              mov.l   r7, r10
  FFF78028  4B98              add     r9, r8
loc_FFF7802A:
  ; XREF IN: 0xFFF78037(Code_Near_Jump)
  FFF7802A  5885              movu.b  [r8], r5
  FFF7802C  75552F            cmp     #2Fh, r5 ; '/'
  FFF7802F  16                beq.s   loc_FFF78035  ; XREF OUT: 0xFFF78035:loc_FFF78035
  FFF78030  75555C            cmp     #5Ch, r5 ; '\'
  FFF78033  210E              bne.b   loc_FFF78041  ; XREF OUT: 0xFFF78041:loc_FFF78041
loc_FFF78035:
  ; XREF IN: 0xFFF7802F(Code_Near_Jump)
  FFF78035  6218              add     #1, r8
  FFF78037  2EF3              bra.b   loc_FFF7802A  ; XREF OUT: 0xFFF7802A:loc_FFF7802A
loc_FFF78039:
  ; XREF IN: 0xFFF7800F(Code_Near_Jump), 0xFFF78024(Code_Near_Jump)
  FFF78039  EF7B              mov.l   r7, r11
  FFF7803B  A9FF              mov.l   1Ch[r7], r7
loc_FFF7803D:
  ; XREF IN: 0xFFF77FEC(Code_Near_Jump)
  FFF7803D  6107              cmp     #0, r7
  FFF7803F  21AF              bne.b   loc_FFF77FEE  ; XREF OUT: 0xFFF77FEE:loc_FFF77FEE
loc_FFF78041:
  ; XREF IN: 0xFFF77FF3(Code_Near_Jump), 0xFFF78033(Code_Near_Jump)
  FFF78041  E3C8              mov.l   r8, [r12]
  FFF78043  610D              cmp     #0, r13
  FFF78045  13                beq.s   loc_FFF78048  ; XREF OUT: 0xFFF78048:loc_FFF78048
  FFF78046  E3DB              mov.l   r11, [r13]
loc_FFF78048:
  ; XREF IN: 0xFFF78045(Code_Near_Jump)
  FFF78048  EFA1              mov.l   r10, r1
  FFF7804A  3F6D08            rtsd    #20h, r6-r13
