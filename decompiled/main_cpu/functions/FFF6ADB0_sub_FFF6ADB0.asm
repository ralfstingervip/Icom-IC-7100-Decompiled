; ============================================================================
; Function: sub_FFF6ADB0
; Address:  0xFFF6ADB0 - 0xFFF6AE00 (size=80 bytes, chunks=1)
; Callees (7):
;   -> 0xFFF6B365 (sub_FFF6B365) [Code_Near_Call]
;   -> 0xFFF6B3C0 (sub_FFF6B3C0) [Code_Near_Call]
;   -> 0xFFF6B3F3 (sub_FFF6B3F3) [Code_Near_Jump]
;   -> 0xFFF6872F (sub_FFF6872F) [Code_Near_Call]
;   -> 0xFFF445DE (sub_FFF445DE) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Jump]
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
; ============================================================================

sub_FFF6ADB0:
  ; XREF IN: 0xFFF7FB34(Data_Offset)
  FFF6ADB0  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF6ADB6  5A453001          movu.b  130h[r4], r5
  FFF6ADBA  6115              cmp     #1, r5
  FFF6ADBC  2032              beq.b   loc_FFF6ADEE  ; XREF OUT: 0xFFF6ADEE:loc_FFF6ADEE
  FFF6ADBE  FB42D41A0100      mov.l   #byte_11AD4, r4  ; XREF OUT: 0x00011AD4:byte_11AD4
  FFF6ADC4  5845              movu.b  [r4], r5
  FFF6ADC6  6115              cmp     #1, r5
  FFF6ADC8  2026              beq.b   loc_FFF6ADEE  ; XREF OUT: 0xFFF6ADEE:loc_FFF6ADEE
  FFF6ADCA  6661              mov.l   #6, r1
  FFF6ADCC  399905            bsr.w   sub_FFF6B365  ; XREF OUT: 0xFFF6B365:sub_FFF6B365
  FFF6ADCF  39F105            bsr.w   sub_FFF6B3C0  ; XREF OUT: 0xFFF6B3C0:sub_FFF6B3C0
  FFF6ADD2  6101              cmp     #0, r1
  FFF6ADD4  14                beq.s   loc_FFF6ADD8  ; XREF OUT: 0xFFF6ADD8:loc_FFF6ADD8
  FFF6ADD5  381E06            bra.w   sub_FFF6B3F3  ; XREF OUT: 0xFFF6B3F3:sub_FFF6B3F3
loc_FFF6ADD8:
  ; XREF IN: 0xFFF6ADD4(Code_Near_Jump)
  FFF6ADD8  0557D9FF          bsr.a   sub_FFF6872F  ; XREF OUT: 0xFFF6872F:sub_FFF6872F
  FFF6ADDC  6101              cmp     #0, r1
  FFF6ADDE  11                beq.s   loc_FFF6ADE7  ; XREF OUT: 0xFFF6ADE7:loc_FFF6ADE7
  FFF6ADDF  05FF97FD          bsr.a   sub_FFF445DE  ; XREF OUT: 0xFFF445DE:sub_FFF445DE
  FFF6ADE3  6101              cmp     #0, r1
  FFF6ADE5  211A              bne.b   loc_FFF6ADFF  ; XREF OUT: 0xFFF6ADFF:loc_FFF6ADFF
loc_FFF6ADE7:
  ; XREF IN: 0xFFF6ADDE(Code_Near_Jump)
  FFF6ADE7  754173            mov.l   #73h, r1 ; 's'
  FFF6ADEA  040313FD          bra.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
loc_FFF6ADEE:
  ; XREF IN: 0xFFF6ADBC(Code_Near_Jump), 0xFFF6ADC8(Code_Near_Jump)
  FFF6ADEE  6603              mov.l   #0, r3
  FFF6ADF0  FB225AA9F6FF      mov.l   #sub_FFF6A95A, r2  ; XREF OUT: 0xFFF6A95A:sub_FFF6A95A
  FFF6ADF6  EF34              mov.l   r3, r4
  FFF6ADF8  754123            mov.l   #23h, r1 ; '#'
  FFF6ADFB  047261FA          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
loc_FFF6ADFF:
  ; XREF IN: 0xFFF6ADE5(Code_Near_Jump)
  FFF6ADFF  02                rts
