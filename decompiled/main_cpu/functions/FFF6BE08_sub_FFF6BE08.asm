; ============================================================================
; Function: sub_FFF6BE08
; Address:  0xFFF6BE08 - 0xFFF6BE3A (size=50 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF6A085 (sub_FFF6A016) [Code_Near_Call]
;   <- 0xFFF6A0FD (sub_FFF6A016) [Code_Near_Call]
;   <- 0xFFF6A8E6 (sub_FFF6A2BA) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF662B7 (sub_FFF662B7) [Code_Near_Jump]
; Strings referenced (1):
;   0xFFF9CEF3: 'C:\\IC-7100\\VoiceTx\\voicetx1.wav'
; ============================================================================

sub_FFF6BE08:
  ; XREF IN: 0xFFF6A085(Code_Near_Call), 0xFFF6A0FD(Code_Near_Call), 0xFFF6A8E6(Code_Near_Call)
  FFF6BE08  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF6BE0E  B94D              movu.w  0Ah[r4], r5
  FFF6BE10  755538            cmp     #38h, r5 ; '8'
  FFF6BE13  2115              bne.b   loc_FFF6BE28  ; XREF OUT: 0xFFF6BE28:loc_FFF6BE28
  FFF6BE15  FB52461C0100      mov.l   #byte_11C46, r5  ; XREF OUT: 0x00011C46:byte_11C46
  FFF6BE1B  5854              movu.b  [r5], r4
  FFF6BE1D  FB12F3CEF9FF      mov.l   #aCIc7100Voicetx, r1; "C:\\IC-7100\\VoiceTx\\voicetx1.wav"  ; XREF OUT: 0xFFF9CEF3:aCIc7100Voicetx
  FFF6BE23  6C54              shll    #5, r4
  FFF6BE25  4B41              add     r4, r1
  FFF6BE27  09                bra.s   loc_FFF6BE30  ; XREF OUT: 0xFFF6BE30:loc_FFF6BE30
loc_FFF6BE28:
  ; XREF IN: 0xFFF6BE13(Code_Near_Jump)
  FFF6BE28  FB426479F8FF      mov.l   #byte_FFF87964, r4; BE32 data -> 0xFFF9F264  ; XREF OUT: 0xFFF87964:byte_FFF87964
  FFF6BE2E  EC41              mov.l   [r4], r1
loc_FFF6BE30:
  ; XREF IN: 0xFFF6BE27(Code_Near_Jump)
  FFF6BE30  FB2218210000      mov.l   #byte_2118, r2  ; XREF OUT: 0x00002118:byte_2118
  FFF6BE36  0481A4FF          bra.a   sub_FFF662B7  ; XREF OUT: 0xFFF662B7:sub_FFF662B7
