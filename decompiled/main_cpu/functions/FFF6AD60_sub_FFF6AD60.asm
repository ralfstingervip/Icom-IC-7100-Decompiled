; ============================================================================
; Function: sub_FFF6AD60
; Address:  0xFFF6AD60 - 0xFFF6ADB0 (size=80 bytes, chunks=1)
; Callees (7):
;   -> 0xFFF6B365 (sub_FFF6B365) [Code_Near_Call]
;   -> 0xFFF6B3C0 (sub_FFF6B3C0) [Code_Near_Call]
;   -> 0xFFF6B3F3 (sub_FFF6B3F3) [Code_Near_Jump]
;   -> 0xFFF6872F (sub_FFF6872F) [Code_Near_Call]
;   -> 0xFFF445DE (sub_FFF445DE) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Jump]
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
; ============================================================================

sub_FFF6AD60:
  ; XREF IN: 0xFFF7FB28(Data_Offset)
  FFF6AD60  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF6AD66  5A453001          movu.b  130h[r4], r5
  FFF6AD6A  6115              cmp     #1, r5
  FFF6AD6C  2032              beq.b   loc_FFF6AD9E  ; XREF OUT: 0xFFF6AD9E:loc_FFF6AD9E
  FFF6AD6E  FB42D41A0100      mov.l   #byte_11AD4, r4  ; XREF OUT: 0x00011AD4:byte_11AD4
  FFF6AD74  5845              movu.b  [r4], r5
  FFF6AD76  6115              cmp     #1, r5
  FFF6AD78  2026              beq.b   loc_FFF6AD9E  ; XREF OUT: 0xFFF6AD9E:loc_FFF6AD9E
  FFF6AD7A  6651              mov.l   #5, r1
  FFF6AD7C  39E905            bsr.w   sub_FFF6B365  ; XREF OUT: 0xFFF6B365:sub_FFF6B365
  FFF6AD7F  394106            bsr.w   sub_FFF6B3C0  ; XREF OUT: 0xFFF6B3C0:sub_FFF6B3C0
  FFF6AD82  6101              cmp     #0, r1
  FFF6AD84  14                beq.s   loc_FFF6AD88  ; XREF OUT: 0xFFF6AD88:loc_FFF6AD88
  FFF6AD85  386E06            bra.w   sub_FFF6B3F3  ; XREF OUT: 0xFFF6B3F3:sub_FFF6B3F3
loc_FFF6AD88:
  ; XREF IN: 0xFFF6AD84(Code_Near_Jump)
  FFF6AD88  05A7D9FF          bsr.a   sub_FFF6872F  ; XREF OUT: 0xFFF6872F:sub_FFF6872F
  FFF6AD8C  6101              cmp     #0, r1
  FFF6AD8E  11                beq.s   loc_FFF6AD97  ; XREF OUT: 0xFFF6AD97:loc_FFF6AD97
  FFF6AD8F  054F98FD          bsr.a   sub_FFF445DE  ; XREF OUT: 0xFFF445DE:sub_FFF445DE
  FFF6AD93  6101              cmp     #0, r1
  FFF6AD95  211A              bne.b   loc_FFF6ADAF  ; XREF OUT: 0xFFF6ADAF:loc_FFF6ADAF
loc_FFF6AD97:
  ; XREF IN: 0xFFF6AD8E(Code_Near_Jump)
  FFF6AD97  754172            mov.l   #72h, r1 ; 'r'
  FFF6AD9A  045313FD          bra.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
loc_FFF6AD9E:
  ; XREF IN: 0xFFF6AD6C(Code_Near_Jump), 0xFFF6AD78(Code_Near_Jump)
  FFF6AD9E  6603              mov.l   #0, r3
  FFF6ADA0  FB225AA9F6FF      mov.l   #sub_FFF6A95A, r2  ; XREF OUT: 0xFFF6A95A:sub_FFF6A95A
  FFF6ADA6  EF34              mov.l   r3, r4
  FFF6ADA8  754123            mov.l   #23h, r1 ; '#'
  FFF6ADAB  04C261FA          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
loc_FFF6ADAF:
  ; XREF IN: 0xFFF6AD95(Code_Near_Jump)
  FFF6ADAF  02                rts
