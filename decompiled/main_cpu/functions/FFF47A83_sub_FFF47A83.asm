; ============================================================================
; Function: sub_FFF47A83
; Address:  0xFFF47A83 - 0xFFF47B13 (size=144 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF47C0B (sub_FFF47B13) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF499A6 (sub_FFF499A6) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CCFE: '$$CRC        '
; ============================================================================

sub_FFF47A83:
  ; XREF IN: 0xFFF47C0B(Code_Near_Call)
  FFF47A83  6E68              pushm   r6-r8
  FFF47A85  FB82AC390000      mov.l   #byte_39AC, r8  ; XREF OUT: 0x000039AC:byte_39AC
  FFF47A8B  5C83              movu.w  [r8], r3
  FFF47A8D  76034E01          cmp     #14Eh, r3
  FFF47A91  2B0E              ble.b   loc_FFF47A9F  ; XREF OUT: 0xFFF47A9F:loc_FFF47A9F
  FFF47A93  6603              mov.l   #0, r3
  FFF47A95  FB52A5E10000      mov.l   #byte_E1A5, r5  ; XREF OUT: 0x0000E1A5:byte_E1A5
  FFF47A9B  D383              mov.w   r3, [r8]
  FFF47A9D  F059              bclr    #1, [r5].b
loc_FFF47A9F:
  ; XREF IN: 0xFFF47A91(Code_Near_Jump)
  FFF47A9F  6113              cmp     #1, r3
  FFF47AA1  2B6F              ble.b   loc_FFF47B10  ; XREF OUT: 0xFFF47B10:loc_FFF47B10
  FFF47AA3  FB72A5E10000      mov.l   #byte_E1A5, r7  ; XREF OUT: 0x0000E1A5:byte_E1A5
  FFF47AA9  F471              btst    #1, [r7].b
  FFF47AAB  213F              bne.b   loc_FFF47AEA  ; XREF OUT: 0xFFF47AEA:loc_FFF47AEA
  FFF47AAD  FB12B5E20000      mov.l   #byte_E2B5, r1  ; XREF OUT: 0x0000E2B5:byte_E2B5
  FFF47AB3  FB22FECCF9FF      mov.l   #aCrc_0, r2; "$$CRC        "  ; XREF OUT: 0xFFF9CCFE:aCrc_0
  FFF47AB9  EF16              mov.l   r1, r6
  FFF47ABB  6153              cmp     #5, r3
  FFF47ABD  280C              bge.b   loc_FFF47AC9  ; XREF OUT: 0xFFF47AC9:loc_FFF47AC9
  FFF47ABF  053C3B03          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF47AC3  6101              cmp     #0, r1
  FFF47AC5  210E              bne.b   loc_FFF47AD3  ; XREF OUT: 0xFFF47AD3:loc_FFF47AD3
  FFF47AC7  2E23              bra.b   loc_FFF47AEA  ; XREF OUT: 0xFFF47AEA:loc_FFF47AEA
loc_FFF47AC9:
  ; XREF IN: 0xFFF47ABD(Code_Near_Jump)
  FFF47AC9  6653              mov.l   #5, r3
  FFF47ACB  05303B03          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF47ACF  6101              cmp     #0, r1
  FFF47AD1  2017              beq.b   loc_FFF47AE8  ; XREF OUT: 0xFFF47AE8:loc_FFF47AE8
loc_FFF47AD3:
  ; XREF IN: 0xFFF47AC5(Code_Near_Jump)
  FFF47AD3  5C83              movu.w  [r8], r3
  FFF47AD5  7165FF            add     #-1, r6, r5
  FFF47AD8  FEC354            movu.b  [r3, r5], r4
  FFF47ADB  755424            cmp     #24h, r4 ; '$'
  FFF47ADE  FCDB50            sceq.l  r5
  FFF47AE1  D385              mov.w   r5, [r8]
  FFF47AE3  1F                bne.s   loc_FFF47AEA  ; XREF OUT: 0xFFF47AEA:loc_FFF47AEA
  FFF47AE4  F86424            mov.b   #24h, [r6] ; '$'
  FFF47AE7  0B                bra.s   loc_FFF47AEA  ; XREF OUT: 0xFFF47AEA:loc_FFF47AEA
loc_FFF47AE8:
  ; XREF IN: 0xFFF47AD1(Code_Near_Jump)
  FFF47AE8  F071              bset    #1, [r7].b
loc_FFF47AEA:
  ; XREF IN: 0xFFF47AAB(Code_Near_Jump), 0xFFF47AC7(Code_Near_Jump), 0xFFF47AE3(Code_Near_Jump), 0xFFF47AE7(Code_Near_Jump)
  FFF47AEA  F471              btst    #1, [r7].b
  FFF47AEC  2024              beq.b   loc_FFF47B10  ; XREF OUT: 0xFFF47B10:loc_FFF47B10
  FFF47AEE  5C83              movu.w  [r8], r3
  FFF47AF0  FB52B4E20000      mov.l   #byte_E2B4, r5  ; XREF OUT: 0x0000E2B4:byte_E2B4
  FFF47AF6  FEC354            movu.b  [r3, r5], r4
  FFF47AF9  61D4              cmp     #0Dh, r4
  FFF47AFB  2115              bne.b   loc_FFF47B10  ; XREF OUT: 0xFFF47B10:loc_FFF47B10
  FFF47AFD  39A91E            bsr.w   sub_FFF499A6  ; XREF OUT: 0xFFF499A6:sub_FFF499A6
  FFF47B00  6605              mov.l   #0, r5
  FFF47B02  FB424DE20000      mov.l   #byte_E24D, r4  ; XREF OUT: 0x0000E24D:byte_E24D
  FFF47B08  F07C              bclr    #4, [r7].b
  FFF47B0A  C345              mov.b   r5, [r4]
  FFF47B0C  D385              mov.w   r5, [r8]
  FFF47B0E  F079              bclr    #1, [r7].b
loc_FFF47B10:
  ; XREF IN: 0xFFF47AA1(Code_Near_Jump), 0xFFF47AEC(Code_Near_Jump), 0xFFF47AFB(Code_Near_Jump)
  FFF47B10  3F6803            rtsd    #0Ch, r6-r8
