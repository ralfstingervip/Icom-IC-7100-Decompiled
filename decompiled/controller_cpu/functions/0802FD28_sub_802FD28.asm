; ============================================================================
; Function: sub_802FD28
; Address:  0x0802FD28 - 0x0802FD84 (size=92 bytes, chunks=1)
; Callers (291):
;   <- 0x0800500C (sub_8004FE4) [Code_Near_Call]
;   <- 0x0800544A (sub_8005416) [Code_Near_Call]
;   <- 0x080054CA (sub_8005496) [Code_Near_Call]
;   <- 0x0800556C (sub_8005540) [Code_Near_Call]
;   <- 0x0802F302 (sub_802F2E2) [Code_Near_Call]
;   <- 0x0802FCEE (sub_802FCD8) [Code_Near_Call]
;   <- 0x0802FFE8 (sub_802FFD2) [Code_Near_Call]
;   <- 0x08030598 (sub_8030588) [Code_Near_Call]
;   <- 0x08031C7E (sub_8031BA6) [Code_Near_Call]
;   <- 0x08031CC4 (sub_8031BA6) [Code_Near_Call]
;   <- 0x08033B38 (sub_8033990) [Code_Near_Call]
;   <- 0x08033C4E (sub_8033990) [Code_Near_Call]
;   <- 0x08033C84 (sub_8033990) [Code_Near_Call]
;   <- 0x08033CA4 (sub_8033990) [Code_Near_Call]
;   <- 0x08034238 (sub_8034050) [Code_Near_Call]
;   <- 0x0803463E (sub_80343B4) [Code_Near_Call]
;   <- 0x08034CDA (sub_80348F4) [Code_Near_Call]
;   <- 0x0803530E (sub_803520E) [Code_Near_Call]
;   <- 0x08035466 (sub_803520E) [Code_Near_Call]
;   <- 0x0803549C (sub_803520E) [Code_Near_Call]
;   <- 0x08035522 (sub_803520E) [Code_Near_Call]
;   <- 0x08035558 (sub_803520E) [Code_Near_Call]
;   <- 0x080357D6 (sub_803520E) [Code_Near_Call]
;   <- 0x0803580C (sub_803520E) [Code_Near_Call]
;   <- 0x08035892 (sub_803520E) [Code_Near_Call]
;   <- 0x080358C8 (sub_803520E) [Code_Near_Call]
;   <- 0x0803594E (sub_803520E) [Code_Near_Call]
;   <- 0x0803664A (sub_8036142) [Code_Near_Call]
;   <- 0x080366E2 (sub_8036142) [Code_Near_Call]
;   <- 0x08036742 (sub_8036142) [Code_Near_Call]
;   <- 0x08036788 (sub_8036142) [Code_Near_Call]
;   <- 0x08036AD6 (sub_8036142) [Code_Near_Call]
;   <- 0x08037030 (sub_8036142) [Code_Near_Call]
;   <- 0x08037360 (sub_8036142) [Code_Near_Call]
;   <- 0x08037526 (sub_8036142) [Code_Near_Call]
;   <- 0x08037580 (sub_8036142) [Code_Near_Call]
;   <- 0x080375AA (sub_8036142) [Code_Near_Call]
;   <- 0x0803762E (sub_8036142) [Code_Near_Call]
;   <- 0x08037688 (sub_8036142) [Code_Near_Call]
;   <- 0x08037A7C (sub_8036142) [Code_Near_Call]
;   <- 0x08037BEE (sub_8036142) [Code_Near_Call]
;   <- 0x08037E86 (sub_8036142) [Code_Near_Call]
;   <- 0x08038178 (sub_8036142) [Code_Near_Call]
;   <- 0x080381EE (sub_8036142) [Code_Near_Call]
;   <- 0x080382AA (sub_8036142) [Code_Near_Call]
;   <- 0x08038452 (sub_8036142) [Code_Near_Call]
;   <- 0x080384B2 (sub_8036142) [Code_Near_Call]
;   <- 0x080384EE (sub_8036142) [Code_Near_Call]
;   <- 0x08038530 (sub_8036142) [Code_Near_Call]
;   <- 0x08038586 (sub_8036142) [Code_Near_Call]
;   ... (241 more callers)
; Callees (3):
;   -> 0x08030650 (sub_8030650) [Code_Near_Call]
;   -> 0x080310E4 (sub_80310E4) [Code_Near_Call]
;   -> 0x08030582 (sub_8030528) [Code_Near_Jump]
; ============================================================================

sub_802FD28:
  ; XREF IN: 0x0800500C(Code_Near_Call), 0x0800544A(Code_Near_Call), 0x080054CA(Code_Near_Call), 0x0800556C(Code_Near_Call), 0x0802F302(Code_Near_Call), 0x0802FCEE(Code_Near_Call), 0x0802FFE8(Code_Near_Call), 0x08030598(Code_Near_Call), ... (+283)
  0802FD28  2DE9F04E          PUSH.W  {R4-R7,R9-R11,LR}
  0802FD2C  0446              MOV     R4, R0
  0802FD2E  0D46              MOV     R5, R1
  0802FD30  0026              MOVS    R6, #0
  0802FD32  0027              MOVS    R7, #0
  0802FD34  0FF24C09          ADR.W   R9, unk_802FD84  ; XREF OUT: 0x0802FD84:unk_802FD84
  0802FD38  DFF8C0A8          LDR.W   R10, =unk_20001044  ; XREF OUT: 0x080305FC:off_80305FC, 0x20001044:unk_20001044
  0802FD3C  012D              CMP     R5, #1
  0802FD3E  1BDB              BLT     loc_802FD78  ; XREF OUT: 0x0802FD78:loc_802FD78
loc_802FD40:
  ; XREF IN: 0x0802FD76(Code_Near_Jump)
  0802FD40  07EB040B          ADD.W   R11, R7, R4
  0802FD44  5846              MOV     R0, R11
  0802FD46  00F083FC          BL      sub_8030650  ; XREF OUT: 0x08030650:sub_8030650
  0802FD4A  20B9              CBNZ    R0, loc_802FD56  ; XREF OUT: 0x0802FD56:loc_802FD56
  0802FD4C  385D              LDRB    R0, [R7,R4]
  0802FD4E  2028              CMP     R0, #0x20 ; ' '
  0802FD50  0ED0              BEQ     loc_802FD70  ; XREF OUT: 0x0802FD70:loc_802FD70
  0802FD52  7E1C              ADDS    R6, R7, #1
  0802FD54  0CE0              B       loc_802FD70  ; XREF OUT: 0x0802FD70:loc_802FD70
loc_802FD56:
  ; XREF IN: 0x0802FD4A(Code_Near_Jump)
  0802FD56  9AF80900          LDRB.W  R0, [R10,#(byte_2000104D - 0x20001044)]  ; XREF OUT: 0x2000104D:byte_2000104D
  0802FD5A  0006              LSLS    R0, R0, #0x18
  0802FD5C  05D5              BPL     loc_802FD6A  ; XREF OUT: 0x0802FD6A:loc_802FD6A
  0802FD5E  0222              MOVS    R2, #2
  0802FD60  4946              MOV     R1, R9
  0802FD62  5846              MOV     R0, R11
  0802FD64  01F0BEF9          BL      sub_80310E4  ; XREF OUT: 0x080310E4:sub_80310E4
  0802FD68  00B1              CBZ     R0, loc_802FD6C  ; XREF OUT: 0x0802FD6C:loc_802FD6C
loc_802FD6A:
  ; XREF IN: 0x0802FD5C(Code_Near_Jump)
  0802FD6A  BE1C              ADDS    R6, R7, #2
loc_802FD6C:
  ; XREF IN: 0x0802FD68(Code_Near_Jump)
  0802FD6C  7F1C              ADDS    R7, R7, #1
  0802FD6E  FFB2              UXTB    R7, R7
loc_802FD70:
  ; XREF IN: 0x0802FD50(Code_Near_Jump), 0x0802FD54(Code_Near_Jump)
  0802FD70  7F1C              ADDS    R7, R7, #1
  0802FD72  FFB2              UXTB    R7, R7
  0802FD74  AF42              CMP     R7, R5
  0802FD76  E3DB              BLT     loc_802FD40  ; XREF OUT: 0x0802FD40:loc_802FD40
loc_802FD78:
  ; XREF IN: 0x0802FD3E(Code_Near_Jump)
  0802FD78  F6B2              UXTB    R6, R6
  0802FD7A  B542              CMP     R5, R6
  0802FD7C  88BF              IT HI
  0802FD7E  3546              MOVHI   R5, R6
  0802FD80  00F0FFBB          B.W     loc_8030582  ; XREF OUT: 0x08030582:loc_8030582
