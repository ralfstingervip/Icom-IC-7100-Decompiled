; ============================================================================
; Function: sub_FFF364CE
; Address:  0xFFF364CE - 0xFFF36512 (size=68 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF35D79 (sub_FFF35D6D) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF36083 (sub_FFF36083) [Code_Near_Call]
;   -> 0xFFF193E0 (sub_FFF193E0) [Code_Near_Jump]
; ============================================================================

sub_FFF364CE:
  ; XREF IN: 0xFFF35D79(Code_Near_Call)
  FFF364CE  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF364D4  F452              btst    #2, [r5].b
  FFF364D6  203B              beq.b   loc_FFF36511  ; XREF OUT: 0xFFF36511:loc_FFF36511
  FFF364D8  FB4250340000      mov.l   #byte_3450, r4  ; XREF OUT: 0x00003450:byte_3450
  FFF364DE  B24D              movu.b  9[r4], r5
  FFF364E0  6105              cmp     #0, r5
  FFF364E2  202F              beq.b   loc_FFF36511  ; XREF OUT: 0xFFF36511:loc_FFF36511
  FFF364E4  399FFB            bsr.w   sub_FFF36083  ; XREF OUT: 0xFFF36083:sub_FFF36083
  FFF364E7  FB4284070000      mov.l   #byte_784, r4  ; XREF OUT: 0x00000784:byte_784
  FFF364ED  5845              movu.b  [r4], r5
  FFF364EF  FB3294070000      mov.l   #byte_794, r3  ; XREF OUT: 0x00000794:byte_794
  FFF364F5  FC3435            xor     [r3], r5
  FFF364F8  2019              beq.b   loc_FFF36511  ; XREF OUT: 0xFFF36511:loc_FFF36511
  FFF364FA  FB52CAB10000      mov.l   #byte_B1CA, r5  ; XREF OUT: 0x0000B1CA:byte_B1CA
  FFF36500  F05F              bclr    #7, [r5].b
  FFF36502  F056              bset    #6, [r5].b
  FFF36504  FB4202DA0000      mov.l   #byte_DA02, r4  ; XREF OUT: 0x0000DA02:byte_DA02
  FFF3650A  3C4100            mov.b   #0, 1[r4]
  FFF3650D  04D32EFE          bra.a   sub_FFF193E0  ; XREF OUT: 0xFFF193E0:sub_FFF193E0
loc_FFF36511:
  ; XREF IN: 0xFFF364D6(Code_Near_Jump), 0xFFF364E2(Code_Near_Jump), 0xFFF364F8(Code_Near_Jump)
  FFF36511  02                rts
