; ============================================================================
; Function: sub_FFF16AB2
; Address:  0xFFF16AB2 - 0xFFF16B2A (size=120 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF23E14 (sub_FFF23DA8) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
; ============================================================================

sub_FFF16AB2:
  ; XREF IN: 0xFFF23E14(Code_Near_Call)
  FFF16AB2  7EA6              push.l  r6
  FFF16AB4  FB3250050000      mov.l   #byte_550, r3  ; XREF OUT: 0x00000550:byte_550
  FFF16ABA  5935FE            movu.b  0FEh[r3], r5
  FFF16ABD  6616              mov.l   #1, r6
  FFF16ABF  6105              cmp     #0, r5
  FFF16AC1  1D                bne.s   loc_FFF16AC6  ; XREF OUT: 0xFFF16AC6:loc_FFF16AC6
  FFF16AC2  F934FE01          mov.b   #1, 0FEh[r3]
loc_FFF16AC6:
  ; XREF IN: 0xFFF16AC1(Code_Near_Jump)
  FFF16AC6  5A350101          movu.b  101h[r3], r5
  FFF16ACA  6145              cmp     #4, r5
  FFF16ACC  200D              beq.b   loc_FFF16AD9  ; XREF OUT: 0xFFF16AD9:loc_FFF16AD9
  FFF16ACE  6185              cmp     #8, r5
  FFF16AD0  2114              bne.b   loc_FFF16AE4  ; XREF OUT: 0xFFF16AE4:loc_FFF16AE4
  FFF16AD2  5934FF            movu.b  0FFh[r3], r4
  FFF16AD5  6104              cmp     #0, r4
  FFF16AD7  200D              beq.b   loc_FFF16AE4  ; XREF OUT: 0xFFF16AE4:loc_FFF16AE4
loc_FFF16AD9:
  ; XREF IN: 0xFFF16ACC(Code_Near_Jump)
  FFF16AD9  5A340201          movu.b  102h[r3], r4
  FFF16ADD  6104              cmp     #0, r4
  FFF16ADF  FCD2300201        sceq.b  102h[r3]
loc_FFF16AE4:
  ; XREF IN: 0xFFF16AD0(Code_Near_Jump), 0xFFF16AD7(Code_Near_Jump)
  FFF16AE4  6185              cmp     #8, r5
  FFF16AE6  210C              bne.b   loc_FFF16AF2  ; XREF OUT: 0xFFF16AF2:loc_FFF16AF2
  FFF16AE8  5934FF            movu.b  0FFh[r3], r4
  FFF16AEB  6104              cmp     #0, r4
  FFF16AED  1D                bne.s   loc_FFF16AF2  ; XREF OUT: 0xFFF16AF2:loc_FFF16AF2
  FFF16AEE  6626              mov.l   #2, r6
  FFF16AF0  2E31              bra.b   loc_FFF16B21  ; XREF OUT: 0xFFF16B21:loc_FFF16B21
loc_FFF16AF2:
  ; XREF IN: 0xFFF16AE6(Code_Near_Jump), 0xFFF16AED(Code_Near_Jump)
  FFF16AF2  6165              cmp     #6, r5
  FFF16AF4  2117              bne.b   loc_FFF16B0B  ; XREF OUT: 0xFFF16B0B:loc_FFF16B0B
  FFF16AF6  5A350201          movu.b  102h[r3], r5
  FFF16AFA  6125              cmp     #2, r5
  FFF16AFC  18                bne.s   loc_FFF16B04  ; XREF OUT: 0xFFF16B04:loc_FFF16B04
  FFF16AFD  FA34020103        mov.b   #3, 102h[r3]
  FFF16B02  2E1F              bra.b   loc_FFF16B21  ; XREF OUT: 0xFFF16B21:loc_FFF16B21
loc_FFF16B04:
  ; XREF IN: 0xFFF16AFC(Code_Near_Jump)
  FFF16B04  FA34020102        mov.b   #2, 102h[r3]
  FFF16B09  2E18              bra.b   loc_FFF16B21  ; XREF OUT: 0xFFF16B21:loc_FFF16B21
loc_FFF16B0B:
  ; XREF IN: 0xFFF16AF4(Code_Near_Jump)
  FFF16B0B  6175              cmp     #7, r5
  FFF16B0D  2114              bne.b   loc_FFF16B21  ; XREF OUT: 0xFFF16B21:loc_FFF16B21
  FFF16B0F  5A350201          movu.b  102h[r3], r5
  FFF16B13  6145              cmp     #4, r5
  FFF16B15  1F                bne.s   loc_FFF16B1C  ; XREF OUT: 0xFFF16B1C:loc_FFF16B1C
  FFF16B16  FA34020105        mov.b   #5, 102h[r3]
  FFF16B1B  0E                bra.s   loc_FFF16B21  ; XREF OUT: 0xFFF16B21:loc_FFF16B21
loc_FFF16B1C:
  ; XREF IN: 0xFFF16B15(Code_Near_Jump)
  FFF16B1C  FA34020104        mov.b   #4, 102h[r3]
loc_FFF16B21:
  ; XREF IN: 0xFFF16AF0(Code_Near_Jump), 0xFFF16B02(Code_Near_Jump), 0xFFF16B09(Code_Near_Jump), 0xFFF16B0D(Code_Near_Jump), 0xFFF16B1B(Code_Near_Jump)
  FFF16B21  05E77203          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
  FFF16B25  EF61              mov.l   r6, r1
  FFF16B27  3F6601            rtsd    #4, r6-r6
