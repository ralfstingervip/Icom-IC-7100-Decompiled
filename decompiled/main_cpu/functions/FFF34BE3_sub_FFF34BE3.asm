; ============================================================================
; Function: sub_FFF34BE3
; Address:  0xFFF34BE3 - 0xFFF34C79 (size=150 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF34DB6 (sub_FFF34DB4) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF43846 (sub_FFF43846) [Code_Near_Call]
;   -> 0xFFF34B8E (sub_FFF34B8E) [Code_Near_Call]
;   -> 0xFFF12643 (sub_FFF12643) [Code_Near_Call]
;   -> 0xFFF34BC4 (sub_FFF34BC4) [Code_Near_Call]
; ============================================================================

sub_FFF34BE3:
  ; XREF IN: 0xFFF34DB6(Code_Near_Call)
  FFF34BE3  6E6A              pushm   r6-r10
  FFF34BE5  0561EC00          bsr.a   sub_FFF43846  ; XREF OUT: 0xFFF43846:sub_FFF43846
  FFF34BE9  6101              cmp     #0, r1
  FFF34BEB  2012              beq.b   loc_FFF34BFD  ; XREF OUT: 0xFFF34BFD:loc_FFF34BFD
  FFF34BED  FBA23C340000      mov.l   #byte_343C, r10  ; XREF OUT: 0x0000343C:byte_343C
  FFF34BF3  C5AA0C0D          mov.b   0Ch[r10], 0Dh[r10]
  FFF34BF7  3997FF            bsr.w   sub_FFF34B8E  ; XREF OUT: 0xFFF34B8E:sub_FFF34B8E
  FFF34BFA  3F6A05            rtsd    #14h, r6-r10
loc_FFF34BFD:
  ; XREF IN: 0xFFF34BEB(Code_Near_Jump)
  FFF34BFD  0546DAFD          bsr.a   sub_FFF12643  ; XREF OUT: 0xFFF12643:sub_FFF12643
  FFF34C01  6101              cmp     #0, r1
  FFF34C03  2064              beq.b   loc_FFF34C67  ; XREF OUT: 0xFFF34C67:loc_FFF34C67
  FFF34C05  FB52B4D50000      mov.l   #byte_D5B4, r5  ; XREF OUT: 0x0000D5B4:byte_D5B4
  FFF34C0B  5854              movu.b  [r5], r4
  FFF34C0D  FB32B5D50000      mov.l   #byte_D5B5, r3  ; XREF OUT: 0x0000D5B5:byte_D5B5
  FFF34C13  FBA23C340000      mov.l   #byte_343C, r10  ; XREF OUT: 0x0000343C:byte_343C
  FFF34C19  FC3034            tst     [r3], r4
  FFF34C1C  10                beq.s   loc_FFF34C24  ; XREF OUT: 0xFFF34C24:loc_FFF34C24
  FFF34C1D  C5AA0C0D          mov.b   0Ch[r10], 0Dh[r10]
  FFF34C21  3F6A05            rtsd    #14h, r6-r10
loc_FFF34C24:
  ; XREF IN: 0xFFF34C1C(Code_Near_Jump)
  FFF34C24  59A50D            movu.b  0Dh[r10], r5
  FFF34C27  59A90C            movu.b  0Ch[r10], r9
  FFF34C2A  EF58              mov.l   r5, r8
  FFF34C2C  4759              cmp     r5, r9
  FFF34C2E  2048              beq.b   loc_FFF34C76  ; XREF OUT: 0xFFF34C76:loc_FFF34C76
loc_FFF34C30:
  ; XREF IN: 0xFFF34C5F(Code_Near_Jump)
  FFF34C30  5B88              movu.b  r8, r8
  FFF34C32  FB423E340000      mov.l   #byte_343E, r4  ; XREF OUT: 0x0000343E:byte_343E
  FFF34C38  FEC846            movu.b  [r8, r4], r6
  FFF34C3B  5DA107            movu.w  0Eh[r10], r1
  FFF34C3E  FDA167            shar    #1, r6, r7
  FFF34C41  5B72              movu.b  r7, r2
  FFF34C43  3981FF            bsr.w   sub_FFF34BC4  ; XREF OUT: 0xFFF34BC4:sub_FFF34BC4
  FFF34C46  4376              sub     r7, r6
  FFF34C48  D7A107            mov.w   r1, 0Eh[r10]
  FFF34C4B  5B62              movu.b  r6, r2
  FFF34C4D  6218              add     #1, r8
  FFF34C4F  3975FF            bsr.w   sub_FFF34BC4  ; XREF OUT: 0xFFF34BC4:sub_FFF34BC4
  FFF34C52  5B88              movu.b  r8, r8
  FFF34C54  D7A107            mov.w   r1, 0Eh[r10]
  FFF34C57  61A8              cmp     #0Ah, r8
  FFF34C59  2304              bltu.b  loc_FFF34C5D  ; XREF OUT: 0xFFF34C5D:loc_FFF34C5D
  FFF34C5B  6608              mov.l   #0, r8
loc_FFF34C5D:
  ; XREF IN: 0xFFF34C59(Code_Near_Jump)
  FFF34C5D  4789              cmp     r8, r9
  FFF34C5F  21D1              bne.b   loc_FFF34C30  ; XREF OUT: 0xFFF34C30:loc_FFF34C30
  FFF34C61  C7A80D            mov.b   r8, 0Dh[r10]
  FFF34C64  3F6A05            rtsd    #14h, r6-r10
loc_FFF34C67:
  ; XREF IN: 0xFFF34C03(Code_Near_Jump)
  FFF34C67  FBA23C340000      mov.l   #byte_343C, r10  ; XREF OUT: 0x0000343C:byte_343C
  FFF34C6D  C5AA0C0D          mov.b   0Ch[r10], 0Dh[r10]
  FFF34C71  F9A9078F42        mov.w   #428Fh, 0Eh[r10]
loc_FFF34C76:
  ; XREF IN: 0xFFF34C2E(Code_Near_Jump)
  FFF34C76  3F6A05            rtsd    #14h, r6-r10
