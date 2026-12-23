; ============================================================================
; Function: isr_vec_220
; Address:  0xFFF249CA - 0xFFF24A32 (size=104 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF00370 (non-func) [Code_Near_Jump]
; ============================================================================

isr_vec_220:
  ; XREF IN: 0xFFF00370(Code_Near_Jump)
  FFF249CA  6E67              pushm   r6-r7
  FFF249CC  FB72F6AE0000      mov.l   #byte_AEF6, r7  ; XREF OUT: 0x0000AEF6:byte_AEF6
  FFF249D2  5873              movu.b  [r7], r3
  FFF249D4  FB1E488208        mov.l   #SCI1_BASE, r1  ; XREF OUT: 0x00088248:SCI1_BASE
  FFF249D9  7553FD            cmp     #-3, r3
  FFF249DC  203C              beq.b   loc_FFF24A18  ; XREF OUT: 0xFFF24A18:loc_FFF24A18
  FFF249DE  FB621C340000      mov.l   #byte_341C, r6  ; XREF OUT: 0x0000341C:byte_341C
  FFF249E4  5C62              movu.w  [r6], r2
  FFF249E6  FBF21A340000      mov.l   #byte_341A, r15  ; XREF OUT: 0x0000341A:byte_341A
  FFF249EC  06C4F2            cmp     [r15].uw, r2
  FFF249EF  1E                bne.s   loc_FFF249F5  ; XREF OUT: 0xFFF249F5:loc_FFF249F5
  FFF249F0  7545FD            mov.l   #-3, r5
  FFF249F3  2E1E              bra.b   loc_FFF24A11  ; XREF OUT: 0xFFF24A11:loc_FFF24A11
loc_FFF249F5:
  ; XREF IN: 0xFFF249EF(Code_Near_Jump)
  FFF249F5  FB423BAB0000      mov.l   #byte_AB3B, r4  ; XREF OUT: 0x0000AB3B:byte_AB3B
  FFF249FB  FEC245            movu.b  [r2, r4], r5
  FFF249FE  7555FD            cmp     #-3, r5
  FFF24A01  290C              blt.b   loc_FFF24A0D  ; XREF OUT: 0xFFF24A0D:loc_FFF24A0D
  FFF24A03  64F5              and     #0Fh, r5
  FFF24A05  7553FF            cmp     #-1, r3
  FFF24A08  15                beq.s   loc_FFF24A0D  ; XREF OUT: 0xFFF24A0D:loc_FFF24A0D
  FFF24A09  7545FF            mov.l   #-1, r5
  FFF24A0C  0D                bra.s   loc_FFF24A11  ; XREF OUT: 0xFFF24A11:loc_FFF24A11
loc_FFF24A0D:
  ; XREF IN: 0xFFF24A01(Code_Near_Jump), 0xFFF24A08(Code_Near_Jump)
  FFF24A0D  6212              add     #1, r2
  FFF24A0F  D362              mov.w   r2, [r6]
loc_FFF24A11:
  ; XREF IN: 0xFFF249F3(Code_Near_Jump), 0xFFF24A0C(Code_Near_Jump)
  FFF24A11  809D              mov.b   r5, 3[r1]
  FFF24A13  C375              mov.b   r5, [r7]
  FFF24A15  3F6702            rtsd    #8, r6-r7
loc_FFF24A18:
  ; XREF IN: 0xFFF249DC(Code_Near_Jump)
  FFF24A18  FB5280B90000      mov.l   #byte_B980, r5  ; XREF OUT: 0x0000B980:byte_B980
  FFF24A1E  F059              bclr    #1, [r5].b
  FFF24A20  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF24A25  F11F02            bclr    #7, 2[r1].b
  FFF24A28  F158DC            bclr    #0, 0DCh[r5].b
  FFF24A2B  F25C1B02          bclr    #4, 21Bh[r5].b
  FFF24A2F  3F6702            rtsd    #8, r6-r7
