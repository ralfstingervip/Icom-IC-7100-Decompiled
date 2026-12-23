; ============================================================================
; Function: sub_FFF0EF25
; Address:  0xFFF0EF25 - 0xFFF0EF8E (size=105 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0E9E5 (sub_FFF0E9E5) [Code_Near_Call]
;   <- 0xFFF0F186 (sub_FFF0F17D) [Code_Near_Jump]
; ============================================================================

sub_FFF0EF25:
  ; XREF IN: 0xFFF0E9E5(Code_Near_Call), 0xFFF0F186(Code_Near_Jump)
  FFF0EF25  FB42078D0000      mov.l   #byte_8D07, r4  ; XREF OUT: 0x00008D07:byte_8D07
  FFF0EF2B  F84401            mov.b   #1, [r4]
  FFF0EF2E  6605              mov.l   #0, r5
  FFF0EF30  FB42F88C0000      mov.l   #byte_8CF8, r4  ; XREF OUT: 0x00008CF8:byte_8CF8
  FFF0EF36  D345              mov.w   r5, [r4]
  FFF0EF38  8145              mov.b   r5, 4[r4]
  FFF0EF3A  F14F07            bclr    #7, 7[r4].b
  FFF0EF3D  FB42018D0000      mov.l   #byte_8D01, r4  ; XREF OUT: 0x00008D01:byte_8D01
  FFF0EF43  804D              mov.b   r5, 1[r4]
  FFF0EF45  80C5              mov.b   r5, 2[r4]
  FFF0EF47  FB52DA8C0000      mov.l   #byte_8CDA, r5  ; XREF OUT: 0x00008CDA:byte_8CDA
  FFF0EF4D  F05D              bclr    #5, [r5].b
  FFF0EF4F  F9490200FF        mov.w   #-100h, 4[r4]
  FFF0EF54  FB2E708108        mov.l   #byte_88170, r2  ; XREF OUT: 0x00088170:byte_88170
  FFF0EF59  6605              mov.l   #0, r5
  FFF0EF5B  FB3E007008        mov.l   #ICU_IR_BASE, r3  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF0EF60  F924300A          mov.b   #0Ah, 30h[r2]
  FFF0EF64  C72531            mov.b   r5, 31h[r2]
  FFF0EF67  C72532            mov.b   r5, 32h[r2]
  FFF0EF6A  F9243441          mov.b   #41h, 34h[r2] ; 'A'
  FFF0EF6E  96AD              mov.w   r5, 36h[r2]
  FFF0EF70  3DACFF            mov.w   #-1, 38h[r2]
  FFF0EF73  F12A01            bclr    #2, 1[r2].b
  FFF0EF76  F13897            bclr    #0, 97h[r3].b
  FFF0EF79  5A355C03          movu.b  35Ch[r3], r5
  FFF0EF7D  7625F800          and     #0F8h, r5
  FFF0EF81  6535              or      #3, r5
  FFF0EF83  CB355C03          mov.b   r5, 35Ch[r3]
  FFF0EF87  F23F1202          bclr    #7, 212h[r3].b
  FFF0EF8B  F022              bset    #2, [r2].b
  FFF0EF8D  02                rts
