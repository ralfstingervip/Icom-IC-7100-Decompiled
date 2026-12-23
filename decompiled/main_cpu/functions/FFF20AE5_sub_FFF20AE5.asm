; ============================================================================
; Function: sub_FFF20AE5
; Address:  0xFFF20AE5 - 0xFFF20B0F (size=42 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF20AE5:
  ; XREF IN: 0xFFF7F39C(Data_Offset)
  FFF20AE5  7EA6              push.l  r6
  FFF20AE7  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF20AED  6616              mov.l   #1, r6
  FFF20AEF  F457              btst    #7, [r5].b
  FFF20AF1  15                beq.s   loc_FFF20AF6  ; XREF OUT: 0xFFF20AF6:loc_FFF20AF6
  FFF20AF2  6626              mov.l   #2, r6
  FFF20AF4  2E16              bra.b   loc_FFF20B0A  ; XREF OUT: 0xFFF20B0A:loc_FFF20B0A
loc_FFF20AF6:
  ; XREF IN: 0xFFF20AF1(Code_Near_Jump)
  FFF20AF6  FB22630BF2FF      mov.l   #sub_FFF20B63, r2  ; XREF OUT: 0xFFF20B63:sub_FFF20B63
  FFF20AFC  FB12490BF2FF      mov.l   #sub_FFF20B49, r1  ; XREF OUT: 0xFFF20B49:sub_FFF20B49
  FFF20B02  6604              mov.l   #0, r4
  FFF20B04  75437D            mov.l   #7Dh, r3 ; '}'
  FFF20B07  3949E1            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF20B0A:
  ; XREF IN: 0xFFF20AF4(Code_Near_Jump)
  FFF20B0A  EF61              mov.l   r6, r1
  FFF20B0C  3F6601            rtsd    #4, r6-r6
