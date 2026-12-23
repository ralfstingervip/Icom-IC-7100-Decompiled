; ============================================================================
; Function: sub_FFF6B01A
; Address:  0xFFF6B01A - 0xFFF6B062 (size=72 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF6B365 (sub_FFF6B365) [Code_Near_Call]
;   -> 0xFFF6B3C0 (sub_FFF6B3C0) [Code_Near_Call]
;   -> 0xFFF6B3F3 (sub_FFF6B3F3) [Code_Near_Jump]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Jump]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Jump]
; ============================================================================

sub_FFF6B01A:
  ; XREF IN: 0xFFF7FBD0(Data_Offset)
  FFF6B01A  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF6B020  5A453001          movu.b  130h[r4], r5
  FFF6B024  6115              cmp     #1, r5
  FFF6B026  2030              beq.b   loc_FFF6B056  ; XREF OUT: 0xFFF6B056:loc_FFF6B056
  FFF6B028  FB42D41A0100      mov.l   #byte_11AD4, r4  ; XREF OUT: 0x00011AD4:byte_11AD4
  FFF6B02E  5845              movu.b  [r4], r5
  FFF6B030  6115              cmp     #1, r5
  FFF6B032  2024              beq.b   loc_FFF6B056  ; XREF OUT: 0xFFF6B056:loc_FFF6B056
  FFF6B034  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6B03A  5845              movu.b  [r4], r5
  FFF6B03C  6105              cmp     #0, r5
  FFF6B03E  2123              bne.b   loc_FFF6B061  ; XREF OUT: 0xFFF6B061:loc_FFF6B061
  FFF6B040  754113            mov.l   #13h, r1
  FFF6B043  392203            bsr.w   sub_FFF6B365  ; XREF OUT: 0xFFF6B365:sub_FFF6B365
  FFF6B046  397A03            bsr.w   sub_FFF6B3C0  ; XREF OUT: 0xFFF6B3C0:sub_FFF6B3C0
  FFF6B049  6101              cmp     #0, r1
  FFF6B04B  14                beq.s   loc_FFF6B04F  ; XREF OUT: 0xFFF6B04F:loc_FFF6B04F
  FFF6B04C  38A703            bra.w   sub_FFF6B3F3  ; XREF OUT: 0xFFF6B3F3:sub_FFF6B3F3
loc_FFF6B04F:
  ; XREF IN: 0xFFF6B04B(Code_Near_Jump)
  FFF6B04F  754134            mov.l   #34h, r1 ; '4'
  FFF6B052  049B10FD          bra.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
loc_FFF6B056:
  ; XREF IN: 0xFFF6B026(Code_Near_Jump), 0xFFF6B032(Code_Near_Jump)
  FFF6B056  6603              mov.l   #0, r3
  FFF6B058  6612              mov.l   #1, r2
  FFF6B05A  754147            mov.l   #47h, r1 ; 'G'
  FFF6B05D  04515FFA          bra.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
loc_FFF6B061:
  ; XREF IN: 0xFFF6B03E(Code_Near_Jump)
  FFF6B061  02                rts
