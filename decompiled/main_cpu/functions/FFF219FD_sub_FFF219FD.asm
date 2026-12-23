; ============================================================================
; Function: sub_FFF219FD
; Address:  0xFFF219FD - 0xFFF21A61 (size=100 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF219B9 (sub_FFF21955) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF3EC46 (sub_FFF3EC46) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF1AC5E (sub_FFF1AC5E) [Code_Near_Call]
;   -> 0xFFF3EEF8 (sub_FFF3EEF8) [Code_Near_Call]
;   -> 0xFFF06EFF (sub_FFF06EFF) [Code_Near_Call]
; ============================================================================

sub_FFF219FD:
  ; XREF IN: 0xFFF219B9(Code_Near_Call), 0xFFF2199E(Data_Offset)
  FFF219FD  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF21A03  F456              btst    #6, [r5].b
  FFF21A05  201A              beq.b   loc_FFF21A1F  ; XREF OUT: 0xFFF21A1F:loc_FFF21A1F
  FFF21A07  6601              mov.l   #0, r1
  FFF21A09  053DD201          bsr.a   sub_FFF3EC46  ; XREF OUT: 0xFFF3EC46:sub_FFF3EC46
  FFF21A0D  FB42BFD30000      mov.l   #byte_D3BF, r4  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF21A13  B14D              movu.b  5[r4], r5
  FFF21A15  6DD5              shll    #1Dh, r5
  FFF21A17  69E5              shlr    #1Eh, r5
  FFF21A19  5B54              movu.b  r5, r4
  FFF21A1B  6104              cmp     #0, r4
  FFF21A1D  2141              bne.b   loc_FFF21A5E  ; XREF OUT: 0xFFF21A5E:loc_FFF21A5E
loc_FFF21A1F:
  ; XREF IN: 0xFFF21A05(Code_Near_Jump)
  FFF21A1F  0515CF01          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF21A23  05EFCF01          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF21A27  FBF2C1D50000      mov.l   #byte_D5C1, r15  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF21A2D  59F505            movu.b  5[r15], r5
  FFF21A30  6614              mov.l   #1, r4
  FFF21A32  6DD5              shll    #1Dh, r5
  FFF21A34  69E5              shlr    #1Eh, r5
  FFF21A36  6623              mov.l   #2, r3
  FFF21A38  6602              mov.l   #0, r2
  FFF21A3A  5B51              movu.b  r5, r1
  FFF21A3C  052292FF          bsr.a   sub_FFF1AC5E  ; XREF OUT: 0xFFF1AC5E:sub_FFF1AC5E
  FFF21A40  FBF2C1D50000      mov.l   #byte_D5C1, r15  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF21A46  59F505            movu.b  5[r15], r5
  FFF21A49  6431              and     #3, r1
  FFF21A4B  7625F900          and     #0F9h, r5
  FFF21A4F  6C11              shll    #1, r1
  FFF21A51  5715              or      r1, r5
  FFF21A53  C7F505            mov.b   r5, 5[r15]
  FFF21A56  05A2D401          bsr.a   sub_FFF3EEF8  ; XREF OUT: 0xFFF3EEF8:sub_FFF3EEF8
  FFF21A5A  05A554FE          bsr.a   sub_FFF06EFF  ; XREF OUT: 0xFFF06EFF:sub_FFF06EFF
loc_FFF21A5E:
  ; XREF IN: 0xFFF21A1D(Code_Near_Jump)
  FFF21A5E  6601              mov.l   #0, r1
  FFF21A60  02                rts
