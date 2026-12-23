; ============================================================================
; Function: sub_FFF6FF4C
; Address:  0xFFF6FF4C - 0xFFF6FF7F (size=51 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0E7AB (sub_FFF0E75E) [Code_Near_Call]
;   <- 0xFFF0ED87 (sub_FFF0EC95) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF6CCA1 (sub_FFF6CCA1) [Code_Near_Call]
;   -> 0xFFF6CF6F (sub_FFF6CF6F) [Code_Near_Jump]
; ============================================================================

sub_FFF6FF4C:
  ; XREF IN: 0xFFF0E7AB(Code_Near_Call), 0xFFF0ED87(Code_Near_Call)
  FFF6FF4C  FB429F2B0100      mov.l   #byte_12B9F, r4  ; XREF OUT: 0x00012B9F:byte_12B9F
  FFF6FF52  5845              movu.b  [r4], r5
  FFF6FF54  6115              cmp     #1, r5
  FFF6FF56  2128              bne.b   loc_FFF6FF7E  ; XREF OUT: 0xFFF6FF7E:loc_FFF6FF7E
  FFF6FF58  FB429E2B0100      mov.l   #byte_12B9E, r4  ; XREF OUT: 0x00012B9E:byte_12B9E
  FFF6FF5E  5845              movu.b  [r4], r5
  FFF6FF60  6105              cmp     #0, r5
  FFF6FF62  211C              bne.b   loc_FFF6FF7E  ; XREF OUT: 0xFFF6FF7E:loc_FFF6FF7E
  FFF6FF64  F84401            mov.b   #1, [r4]
  FFF6FF67  053ACDFF          bsr.a   sub_FFF6CCA1  ; XREF OUT: 0xFFF6CCA1:sub_FFF6CCA1
  FFF6FF6B  FB42E08C0000      mov.l   #byte_8CE0, r4  ; XREF OUT: 0x00008CE0:byte_8CE0
  FFF6FF71  B04D              movu.b  1[r4], r5
  FFF6FF73  6611              mov.l   #1, r1
  FFF6FF75  6105              cmp     #0, r5
  FFF6FF77  1B                bne.s   loc_FFF6FF7A  ; XREF OUT: 0xFFF6FF7A:loc_FFF6FF7A
  FFF6FF78  6601              mov.l   #0, r1
loc_FFF6FF7A:
  ; XREF IN: 0xFFF6FF77(Code_Near_Jump)
  FFF6FF7A  04F5CFFF          bra.a   sub_FFF6CF6F  ; XREF OUT: 0xFFF6CF6F:sub_FFF6CF6F
loc_FFF6FF7E:
  ; XREF IN: 0xFFF6FF56(Code_Near_Jump), 0xFFF6FF62(Code_Near_Jump)
  FFF6FF7E  02                rts
