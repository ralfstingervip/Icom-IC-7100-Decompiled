; ============================================================================
; Function: sub_FFF030DD
; Address:  0xFFF030DD - 0xFFF0314C (size=111 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C033 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0314C (sub_FFF0314C) [Code_Near_Call]
; ============================================================================

sub_FFF030DD:
  ; XREF IN: 0xFFF1C033(Code_Near_Call)
  FFF030DD  7FB8              clrpsw  i
loc_FFF030DF:
  ; XREF IN: 0xFFF030E4(Code_Near_Jump)
  FFF030DF  FD6A05            mvfc    psw, r5
  FFF030E2  7D05              btst    #10h, r5
  FFF030E4  21FB              bne.b   loc_FFF030DF  ; XREF OUT: 0xFFF030DF:loc_FFF030DF
  FFF030E6  FBFE408008        mov.l   #byte_88040, r15  ; XREF OUT: 0x00088040:byte_88040
  FFF030EB  FB1E608008        mov.l   #byte_88060, r1  ; XREF OUT: 0x00088060:byte_88060
  FFF030F0  FB2E808008        mov.l   #byte_88080, r2  ; XREF OUT: 0x00088080:byte_88080
  FFF030F5  FB3EA08008        mov.l   #byte_880A0, r3  ; XREF OUT: 0x000880A0:byte_880A0
  FFF030FA  6604              mov.l   #0, r4
  FFF030FC  754519            mov.l   #19h, r5
  FFF030FF  F9F41083          mov.b   #-7Dh, 10h[r15]
  FFF03103  3C9083            mov.b   #-7Dh, 10h[r1]
  FFF03106  3CA080            mov.b   #-80h, 10h[r2]
  FFF03109  3CB080            mov.b   #-80h, 10h[r3]
  FFF0310C  F9F41123          mov.b   #23h, 11h[r15] ; '#'
  FFF03110  3C9123            mov.b   #23h, 11h[r1] ; '#'
  FFF03113  842C              mov.b   r4, 11h[r2]
  FFF03115  3CB120            mov.b   #20h, 11h[r3] ; ' '
  FFF03118  C7F412            mov.b   r4, 12h[r15]
  FFF0311B  8494              mov.b   r4, 12h[r1]
  FFF0311D  84A4              mov.b   r4, 12h[r2]
  FFF0311F  84B4              mov.b   r4, 12h[r3]
  FFF03121  C7F513            mov.b   r5, 13h[r15]
  FFF03124  849D              mov.b   r5, 13h[r1]
  FFF03126  84AD              mov.b   r5, 13h[r2]
  FFF03128  84BD              mov.b   r5, 13h[r3]
  FFF0312A  FB5E608108        mov.l   #byte_88160, r5  ; XREF OUT: 0x00088160:byte_88160
  FFF0312F  F8542B            mov.b   #2Bh, [r5] ; '+'
  FFF03132  805C              mov.b   r4, 1[r5]
  FFF03134  80D4              mov.b   r4, 2[r5]
  FFF03136  3C54C0            mov.b   #-40h, 4[r5]
  FFF03139  90DC              mov.w   r4, 6[r5]
  FFF0313B  3D5499            mov.w   #-67h, 8[r5]
  FFF0313E  FB5E008108        mov.l   #byte_88100, r5  ; XREF OUT: 0x00088100:byte_88100
  FFF03143  F15D01            bclr    #5, 1[r5].b
  FFF03146  390600            bsr.w   sub_FFF0314C  ; XREF OUT: 0xFFF0314C:sub_FFF0314C
  FFF03149  7FA8              setpsw  i
  FFF0314B  02                rts
