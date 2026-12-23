; ============================================================================
; Function: sub_FFF77D12
; Address:  0xFFF77D12 - 0xFFF77D5A (size=72 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF76E43 (sub_FFF76DE7) [Code_Near_Call]
;   <- 0xFFF79312 (sub_FFF792EB) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF76EA5 (sub_FFF76EA5) [Code_Near_Call]
;   -> 0xFFF7762D (sub_FFF7762D) [Code_Near_Call]
; ============================================================================

sub_FFF77D12:
  ; XREF IN: 0xFFF76E43(Code_Near_Call), 0xFFF79312(Code_Near_Call)
  FFF77D12  6E69              pushm   r6-r9
  FFF77D14  A81F              mov.l   4[r1], r7
  FFF77D16  FB52EC2B0000      mov.l   #byte_2BEC, r5  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF77D1C  EF29              mov.l   r2, r9
  FFF77D1E  EF16              mov.l   r1, r6
  FFF77D20  EC58              mov.l   [r5], r8
  FFF77D22  6107              cmp     #0, r7
  FFF77D24  210D              bne.b   loc_FFF77D31  ; XREF OUT: 0xFFF77D31:loc_FFF77D31
  FFF77D26  2E1A              bra.b   loc_FFF77D40  ; XREF OUT: 0xFFF77D40:loc_FFF77D40
loc_FFF77D28:
  ; XREF IN: 0xFFF77D35(Code_Near_Jump)
  FFF77D28  78F4              bset    #0Fh, r4
  FFF77D2A  907C              mov.w   r4, 2[r7]
  FFF77D2C  EF71              mov.l   r7, r1
  FFF77D2E  3977F1            bsr.w   sub_FFF76EA5  ; XREF OUT: 0xFFF76EA5:sub_FFF76EA5
loc_FFF77D31:
  ; XREF IN: 0xFFF77D24(Code_Near_Jump)
  FFF77D31  B87C              movu.w  2[r7], r4
  FFF77D33  7C04              btst    #0, r4
  FFF77D35  21F3              bne.b   loc_FFF77D28  ; XREF OUT: 0xFFF77D28:loc_FFF77D28
  FFF77D37  6602              mov.l   #0, r2
  FFF77D39  EF93              mov.l   r9, r3
  FFF77D3B  EF71              mov.l   r7, r1
  FFF77D3D  39F0F8            bsr.w   sub_FFF7762D  ; XREF OUT: 0xFFF7762D:sub_FFF7762D
loc_FFF77D40:
  ; XREF IN: 0xFFF77D26(Code_Near_Jump)
  FFF77D40  A8EC              mov.l   0Ch[r6], r4
  FFF77D42  6601              mov.l   #0, r1
  FFF77D44  A8CD              mov.l   0Ch[r4], r5
  FFF77D46  6015              sub     #1, r5
  FFF77D48  A0CD              mov.l   r5, 0Ch[r4]
  FFF77D4A  3E6300            mov.l   #0, 0Ch[r6]
  FFF77D4D  3D6100            mov.w   #0, 2[r6]
  FFF77D50  E5860E01          mov.l   38h[r8], 4[r6]
  FFF77D54  E7860E            mov.l   r6, 38h[r8]
  FFF77D57  3F6904            rtsd    #10h, r6-r9
