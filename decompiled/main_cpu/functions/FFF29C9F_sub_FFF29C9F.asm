; ============================================================================
; Function: sub_FFF29C9F
; Address:  0xFFF29C9F - 0xFFF29D18 (size=121 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF0DBDA (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0DE4E (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0E132 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0E2D1 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF29D42 (sub_FFF29D18) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF29D98 (sub_FFF29D98) [Code_Near_Call]
; ============================================================================

sub_FFF29C9F:
  ; XREF IN: 0xFFF0DBDA(Code_Near_Call), 0xFFF0DE4E(Code_Near_Call), 0xFFF0E132(Code_Near_Call), 0xFFF0E2D1(Code_Near_Call), 0xFFF29D42(Code_Near_Call)
  FFF29C9F  6E69              pushm   r6-r9
  FFF29CA1  7100C0            add     #-40h, sp, sp
  FFF29CA4  EF36              mov.l   r3, r6
  FFF29CA6  EC14              mov.l   [r1], r4
  FFF29CA8  EF27              mov.l   r2, r7
  FFF29CAA  FDC332            shll    #3, r3, r2
  FFF29CAD  FD8343            shlr    #3, r4, r3
  FFF29CB0  FF2542            add     r4, r2, r5
  FFF29CB3  75233F            and     #3Fh, r3 ; '?'
  FFF29CB6  4745              cmp     r4, r5
  FFF29CB8  220C              bgeu.b  loc_FFF29CC4  ; XREF OUT: 0xFFF29CC4:loc_FFF29CC4
  FFF29CBA  A81D              mov.l   4[r1], r5
  FFF29CBC  6215              add     #1, r5
  FFF29CBE  A01D              mov.l   r5, 4[r1]
  FFF29CC0  EC15              mov.l   [r1], r5
  FFF29CC2  4B25              add     r2, r5
loc_FFF29CC4:
  ; XREF IN: 0xFFF29CB8(Code_Near_Jump)
  FFF29CC4  E315              mov.l   r5, [r1]
  FFF29CC6  A81D              mov.l   4[r1], r5
  FFF29CC8  FD9D64            shlr    #1Dh, r6, r4
  FFF29CCB  4B45              add     r4, r5
  FFF29CCD  A01D              mov.l   r5, 4[r1]
  FFF29CCF  711818            add     #18h, r1, r8
  FFF29CD2  711908            add     #8, r1, r9
loc_FFF29CD5:
  ; XREF IN: 0xFFF29CE6(Code_Near_Jump), 0xFFF29D13(Code_Near_Jump)
  FFF29CD5  6106              cmp     #0, r6
  FFF29CD7  203E              beq.b   loc_FFF29D15  ; XREF OUT: 0xFFF29D15:loc_FFF29D15
  FFF29CD9  FD3875            movu.b  [r7+], r5
  FFF29CDC  6016              sub     #1, r6
  FFF29CDE  FE0385            mov.b   r5, [r3, r8]
  FFF29CE1  6213              add     #1, r3
  FFF29CE3  755340            cmp     #40h, r3 ; '@'
  FFF29CE6  21EF              bne.b   loc_FFF29CD5  ; XREF OUT: 0xFFF29CD5:loc_FFF29CD5
  FFF29CE8  EF83              mov.l   r8, r3
  FFF29CEA  754110            mov.l   #10h, r1
  FFF29CED  EF02              mov.l   sp, r2
loc_FFF29CEF:
  ; XREF IN: 0xFFF29D08(Code_Near_Jump)
  FFF29CEF  B0BC              movu.b  3[r3], r4
  FFF29CF1  B0B5              movu.b  2[r3], r5
  FFF29CF3  6D84              shll    #18h, r4
  FFF29CF5  6D05              shll    #10h, r5
  FFF29CF7  5754              or      r5, r4
  FFF29CF9  B03D              movu.b  1[r3], r5
  FFF29CFB  6C85              shll    #8, r5
  FFF29CFD  5754              or      r5, r4
  FFF29CFF  5434              or      [r3], r4
  FFF29D01  FD2224            mov.l   r4, [r2+]
  FFF29D04  6243              add     #4, r3
  FFF29D06  6011              sub     #1, r1
  FFF29D08  21E7              bne.b   loc_FFF29CEF  ; XREF OUT: 0xFFF29CEF:loc_FFF29CEF
  FFF29D0A  EF91              mov.l   r9, r1
  FFF29D0C  EF02              mov.l   sp, r2
  FFF29D0E  398A00            bsr.w   sub_FFF29D98  ; XREF OUT: 0xFFF29D98:sub_FFF29D98
  FFF29D11  6603              mov.l   #0, r3
  FFF29D13  2EC2              bra.b   loc_FFF29CD5  ; XREF OUT: 0xFFF29CD5:loc_FFF29CD5
loc_FFF29D15:
  ; XREF IN: 0xFFF29CD7(Code_Near_Jump)
  FFF29D15  3F6914            rtsd    #50h, r6-r9
