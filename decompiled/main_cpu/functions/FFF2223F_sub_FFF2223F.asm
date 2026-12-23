; ============================================================================
; Function: sub_FFF2223F
; Address:  0xFFF2223F - 0xFFF22277 (size=56 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF222C8 (sub_FFF222C8) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF2223F:
  ; XREF IN: 0xFFF7F3D4(Data_Offset)
  FFF2223F  05F5C601          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF22243  05CFC701          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF22247  398100            bsr.w   sub_FFF222C8  ; XREF OUT: 0xFFF222C8:sub_FFF222C8
  FFF2224A  6101              cmp     #0, r1
  FFF2224C  2019              beq.b   loc_FFF22265  ; XREF OUT: 0xFFF22265:loc_FFF22265
  FFF2224E  FB229422F2FF      mov.l   #sub_FFF22294, r2  ; XREF OUT: 0xFFF22294:sub_FFF22294
  FFF22254  FB127722F2FF      mov.l   #sub_FFF22277, r1  ; XREF OUT: 0xFFF22277:sub_FFF22277
  FFF2225A  6604              mov.l   #0, r4
  FFF2225C  7543C8            mov.l   #-38h, r3
  FFF2225F  39F1C9            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF22262  6611              mov.l   #1, r1
  FFF22264  02                rts
loc_FFF22265:
  ; XREF IN: 0xFFF2224C(Code_Near_Jump)
  FFF22265  6602              mov.l   #0, r2
  FFF22267  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF2226D  6614              mov.l   #1, r4
  FFF2226F  EF23              mov.l   r2, r3
  FFF22271  39DFC9            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF22274  6621              mov.l   #2, r1
  FFF22276  02                rts
