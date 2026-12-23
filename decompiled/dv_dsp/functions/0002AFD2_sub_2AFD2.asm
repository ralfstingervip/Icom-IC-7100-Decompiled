; ============================================================================
; Function: sub_2AFD2
; Address:  0x0002AFD2 - 0x0002B089 (size=183 bytes, chunks=1)
; Callers (2):
;   <- 0x00022CE7 (sub_22BEB) [Code_Near_Call]
;   <- 0x000285BB (sub_28560) [Code_Near_Call]
; ============================================================================

sub_2AFD2:
  ; XREF IN: 0x00022CE7(Code_Near_Call), 0x000285BB(Code_Near_Call)
  0002AFD2  3C2C              mov     #2, AR4
  0002AFD4  1240C0            cmp     T0 == AR4, TC1
  0002AFD7  6D6400A4          bcc     loc_2B07F, TC1  ; XREF OUT: 0x0002B07F:loc_2B07F
  0002AFDB  7C00064A          sub     #6, AR2, T0
  0002AFDF  EC31CE00C26E      amar    *(#word_184DC), XAR4  ; XREF OUT: 0x000184DC:word_184DC
  0002AFE5  AC8B              mov     *AR4(T0), AR4
  0002AFE7  12B4C0            cmp     AR3 < AR4, TC1
  0002AFEA  046464            bcc     loc_2B051, TC1  ; XREF OUT: 0x0002B051:loc_2B051
  0002AFED  22B4              mov     AR3, T0
  0002AFEF  3D4A              || mov #4, AR2
  0002AFF1  1250A0            cmp     T1 == AR2, TC1
  0002AFF4  26C4              sub     AR4, T0
  0002AFF6  046433            bcc     loc_2B02C, TC1  ; XREF OUT: 0x0002B02C:loc_2B02C
  0002AFF9  3C5A              mov     #5, AR2
  0002AFFB  1250A0            cmp     T1 == AR2, TC1
  0002AFFE  046423            bcc     loc_2B024, TC1  ; XREF OUT: 0x0002B024:loc_2B024
  0002B001  3C6A              mov     #6, AR2
  0002B003  1250A0            cmp     T1 == AR2, TC1
  0002B006  046413            bcc     loc_2B01C, TC1  ; XREF OUT: 0x0002B01C:loc_2B01C
  0002B009  3C8A              mov     #8, AR2
  0002B00B  125CA0            cmp     T1 != AR2, TC1
  0002B00E  9674              xcc     !TC1
  0002B010  EC31BE00C16A      amar    *(#word_182D4), XAR3  ; XREF OUT: 0x000182D4:word_182D4
  0002B016  A16B              mov     *AR3(T0), AC1
  0002B018  9E74              || xcc !TC1
  0002B01A  4A18              b       loc_2B034  ; XREF OUT: 0x0002B034:loc_2B034
loc_2B01C:
  ; XREF IN: 0x0002B006(Code_Near_Jump)
  0002B01C  EC31BE00C12A      amar    *(#word_18254), XAR3  ; XREF OUT: 0x00018254:word_18254
  0002B022  4A0E              b       loc_2B032  ; XREF OUT: 0x0002B032:loc_2B032
loc_2B024:
  ; XREF IN: 0x0002AFFE(Code_Near_Jump)
  0002B024  EC31BE00C10A      amar    *(#word_18214), XAR3  ; XREF OUT: 0x00018214:word_18214
  0002B02A  4A06              b       loc_2B032  ; XREF OUT: 0x0002B032:loc_2B032
loc_2B02C:
  ; XREF IN: 0x0002AFF6(Code_Near_Jump)
  0002B02C  EC31BE00C0FA      amar    *(#word_181F4), XAR3  ; XREF OUT: 0x000181F4:word_181F4
loc_2B032:
  ; XREF IN: 0x0002B022(Code_Near_Jump), 0x0002B02A(Code_Near_Jump)
  0002B032  A16B              mov     *AR3(T0), AC1
loc_2B034:
  ; XREF IN: 0x0002B01A(Code_Near_Jump)
  0002B034  7DFFFF11          and     #0FFFFh, AC1, AC1
  0002B038  1A0021            or      #0, AC1, AC2
  0002B03B  2C02              xor     AC0, AC2
  0002B03D  10E502            sfts    AC2, #2, AC3
  0002B040  2823              and     AC2, AC3
  0002B042  1A0021            or      #0, AC1, AC2
  0002B045  2802              and     AC0, AC2
  0002B047  2A32              or      AC3, AC2
  0002B049  EB0128            mov     AC2, dbl(*AR0)
  0002B04C  EB2118            mov     AC1, dbl(*AR1)
  0002B04F  4A36              b       locret_2B087  ; XREF OUT: 0x0002B087:locret_2B087
loc_2B051:
  ; XREF IN: 0x0002AFEA(Code_Near_Jump)
  0002B051  3C6C              mov     #6, AR4
  0002B053  12ACC0            cmp     AR2 != AR4, TC1
  0002B056  50B0              sftl    AR3, #1
  0002B058  9EF4              xccpart !TC1
  0002B05A  7A00000A          mov     #0 << #16, AC0
  0002B05E  23B1              || mov AR3, AC1
  0002B060  7EC27200          or      #0C272h, AC0, AC0
  0002B064  5010              sftl    AC1, #1
  0002B066  2410              add     AC1, AC0
  0002B068  900B              mov     AC0, XAR3
  0002B06A  ED6108            mov     dbl(*AR3), AC0
  0002B06D  7DFFFF00          and     #0FFFFh, AC0, AC0
  0002B071  EB0108            mov     AC0, dbl(*AR0)
  0002B074  ED6108            mov     dbl(*AR3), AC0
  0002B077  100730            sftl    AC0, #-16
  0002B07A  EB2108            mov     AC0, dbl(*AR1)
  0002B07D  4A08              b       locret_2B087  ; XREF OUT: 0x0002B087:locret_2B087
loc_2B07F:
  ; XREF IN: 0x0002AFD7(Code_Near_Jump)
  0002B07F  3C00              mov     #0, AC0
  0002B081  EB2108            mov     AC0, dbl(*AR1)
  0002B084  EB0108            mov     AC0, dbl(*AR0)
locret_2B087:
  ; XREF IN: 0x0002B04F(Code_Near_Jump), 0x0002B07D(Code_Near_Jump)
  0002B087  4804              ret
