; ============================================================================
; Function: sub_FFF17DFC
; Address:  0xFFF17DFC - 0xFFF17E1C (size=32 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF17D99 (sub_FFF17D8D) [Code_Near_Call]
;   <- 0xFFF17DEC (sub_FFF17DE2) [Code_Near_Call]
; ============================================================================

sub_FFF17DFC:
  ; XREF IN: 0xFFF17D99(Code_Near_Call), 0xFFF17DEC(Code_Near_Call)
  FFF17DFC  FB425EA80000      mov.l   #byte_A85E, r4  ; XREF OUT: 0x0000A85E:byte_A85E
  FFF17E02  F442              btst    #2, [r4].b
  FFF17E04  2017              beq.b   loc_FFF17E1B  ; XREF OUT: 0xFFF17E1B:loc_FFF17E1B
  FFF17E06  FB32EA360000      mov.l   #byte_36EA, r3  ; XREF OUT: 0x000036EA:byte_36EA
  FFF17E0C  B8B5              movu.w  4[r3], r5
  FFF17E0E  FB22D42C0000      mov.l   #byte_2CD4, r2  ; XREF OUT: 0x00002CD4:byte_2CD4
  FFF17E14  06C425            cmp     [r2].uw, r5
  FFF17E17  2904              blt.b   loc_FFF17E1B  ; XREF OUT: 0xFFF17E1B:loc_FFF17E1B
  FFF17E19  F04A              bclr    #2, [r4].b
loc_FFF17E1B:
  ; XREF IN: 0xFFF17E04(Code_Near_Jump), 0xFFF17E17(Code_Near_Jump)
  FFF17E1B  02                rts
