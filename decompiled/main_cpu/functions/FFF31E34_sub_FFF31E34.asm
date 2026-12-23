; ============================================================================
; Function: sub_FFF31E34
; Address:  0xFFF31E34 - 0xFFF31E7F (size=75 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2F438 (sub_FFF2F3DC) [Code_Near_Call]
;   <- 0xFFF31B5A (sub_FFF31B1B) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF1A9E2 (sub_FFF1A9E2) [Code_Near_Call]
;   -> 0xFFF25044 (sub_FFF25044) [Code_Near_Call]
;   -> 0xFFF1B36A (sub_FFF1B36A) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
; ============================================================================

sub_FFF31E34:
  ; XREF IN: 0xFFF2F438(Code_Near_Call), 0xFFF31B5A(Code_Near_Call)
  FFF31E34  6E68              pushm   r6-r8
  FFF31E36  6040              sub     #4, sp
  FFF31E38  5B28              movu.b  r2, r8
  FFF31E3A  EF36              mov.l   r3, r6
  FFF31E3C  EF83              mov.l   r8, r3
  FFF31E3E  754220            mov.l   #20h, r2 ; ' '
  FFF31E41  EF17              mov.l   r1, r7
  FFF31E43  7F88              sstr.b
  FFF31E45  EF01              mov.l   sp, r1
  FFF31E47  EC65              mov.l   [r6], r5
  FFF31E49  5C52              movu.w  [r5], r2
  FFF31E4B  05978BFE          bsr.a   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF31E4F  6040              sub     #4, sp
  FFF31E51  3C0202            mov.b   #2, 8+var_6[sp]
  FFF31E54  F8090002          mov.w   #200h, 8+var_8[sp]
  FFF31E58  710104            add     #8+var_4, sp, r1
  FFF31E5B  6624              mov.l   #2, r4
  FFF31E5D  6613              mov.l   #1, r3
  FFF31E5F  EF72              mov.l   r7, r2
  FFF31E61  05E331FF          bsr.a   sub_FFF25044  ; XREF OUT: 0xFFF25044:sub_FFF25044
  FFF31E65  6240              add     #4, sp
  FFF31E67  EF71              mov.l   r7, r1
  FFF31E69  EF82              mov.l   r8, r2
  FFF31E6B  05FF94FE          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF31E6F  EF12              mov.l   r1, r2
  FFF31E71  6644              mov.l   #4, r4
  FFF31E73  754320            mov.l   #20h, r3 ; ' '
  FFF31E76  EF71              mov.l   r7, r1
  FFF31E78  05DB61FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF31E7C  3F6804            rtsd    #10h, r6-r8
