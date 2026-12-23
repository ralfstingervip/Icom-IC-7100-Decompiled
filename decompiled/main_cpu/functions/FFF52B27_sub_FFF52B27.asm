; ============================================================================
; Function: sub_FFF52B27
; Address:  0xFFF52B27 - 0xFFF52B4F (size=40 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF0E6FB (sub_FFF0E6DE) [Code_Near_Jump]
;   <- 0xFFF501BC (sub_FFF50063) [Code_Near_Call]
;   <- 0xFFF5023E (sub_FFF50063) [Code_Near_Call]
;   <- 0xFFF50542 (sub_FFF50505) [Code_Near_Jump]
;   <- 0xFFF54F20 (sub_FFF54EA6) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF52934 (sub_FFF52934) [Code_Near_Call]
;   -> 0xFFF52AC2 (sub_FFF52AC2) [Code_Near_Call]
; ============================================================================

sub_FFF52B27:
  ; XREF IN: 0xFFF0E6FB(Code_Near_Jump), 0xFFF501BC(Code_Near_Call), 0xFFF5023E(Code_Near_Call), 0xFFF50542(Code_Near_Jump), 0xFFF54F20(Code_Near_Call)
  FFF52B27  6E67              pushm   r6-r7
  FFF52B29  FB52EC0E0000      mov.l   #byte_EEC, r5  ; XREF OUT: 0x00000EEC:byte_EEC
  FFF52B2F  B65D              movu.b  19h[r5], r5
  FFF52B31  5B16              movu.b  r1, r6
  FFF52B33  5B27              movu.b  r2, r7
  FFF52B35  4756              cmp     r5, r6
  FFF52B37  1E                bne.s   loc_FFF52B3D  ; XREF OUT: 0xFFF52B3D:loc_FFF52B3D
  FFF52B38  EF71              mov.l   r7, r1
  FFF52B3A  39FAFD            bsr.w   sub_FFF52934  ; XREF OUT: 0xFFF52934:sub_FFF52934
loc_FFF52B3D:
  ; XREF IN: 0xFFF52B37(Code_Near_Jump)
  FFF52B3D  FB520C0F0000      mov.l   #byte_F0C, r5  ; XREF OUT: 0x00000F0C:byte_F0C
  FFF52B43  455619            cmp     19h[r5], r6
  FFF52B46  1E                bne.s   loc_FFF52B4C  ; XREF OUT: 0xFFF52B4C:loc_FFF52B4C
  FFF52B47  EF71              mov.l   r7, r1
  FFF52B49  3979FF            bsr.w   sub_FFF52AC2  ; XREF OUT: 0xFFF52AC2:sub_FFF52AC2
loc_FFF52B4C:
  ; XREF IN: 0xFFF52B46(Code_Near_Jump)
  FFF52B4C  3F6702            rtsd    #8, r6-r7
