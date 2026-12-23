; ============================================================================
; Function: sub_80643B8
; Address:  0x080643B8 - 0x0806442C (size=116 bytes, chunks=1)
; Callers (1):
;   <- 0x0806439E (sub_8064390) [Code_Near_Call]
; Callees (13):
;   -> 0x08064790 (sub_8064790) [Code_Near_Call]
;   -> 0x080311C4 (sub_80311C4) [Code_Near_Call]
;   -> 0x08030E08 (sub_8030E08) [Code_Near_Call]
;   -> 0x0804054C (nullsub_2) [Code_Near_Call]
;   -> 0x08030688 (sub_8030688) [Code_Near_Call]
;   -> 0x08031886 (sub_8031886) [Code_Near_Call]
;   -> 0x08031730 (sub_8031730) [Code_Near_Call]
;   -> 0x080317C0 (sub_80317C0) [Code_Near_Call]
;   -> 0x08032514 (sub_8032514) [Code_Near_Call]
;   -> 0x080325A0 (sub_80325A0) [Code_Near_Call]
;   -> 0x08044E0C (sub_8044E0C) [Code_Near_Call]
;   -> 0x080315E4 (sub_80315E4) [Code_Near_Call]
;   -> 0x0806442C (sub_806442C) [Code_Near_Call]
; ============================================================================

sub_80643B8:
  ; XREF IN: 0x0806439E(Code_Near_Call)
  080643B8  38B5              PUSH    {R3-R5,LR}
  080643BA  00F0E9F9          BL      sub_8064790  ; XREF OUT: 0x08064790:sub_8064790
  080643BE  CCF701FF          BL      sub_80311C4  ; XREF OUT: 0x080311C4:sub_80311C4
  080643C2  CCF721FD          BL      sub_8030E08  ; XREF OUT: 0x08030E08:sub_8030E08
  080643C6  DCF7C1F8          BL      nullsub_2  ; XREF OUT: 0x0804054C:nullsub_2
  080643CA  72B6              CPSID   I
  080643CC  DFF83C54          LDR.W   R5, =byte_20001E24  ; XREF OUT: 0x0806480C:off_806480C, 0x20001E24:byte_20001E24
  080643D0  2022              MOVS    R2, #0x20 ; ' '
  080643D2  0FF25441          ADR.W   R1, unk_8064828  ; XREF OUT: 0x08064828:unk_8064828
  080643D6  2846              MOV     R0, R5
  080643D8  CCF756F9          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  080643DC  62B6              CPSIE   I
  080643DE  CDF752FA          BL      sub_8031886  ; XREF OUT: 0x08031886:sub_8031886
  080643E2  CDF7A5F9          BL      sub_8031730  ; XREF OUT: 0x08031730:sub_8031730
  080643E6  CDF7EBF9          BL      sub_80317C0  ; XREF OUT: 0x080317C0:sub_80317C0
  080643EA  CEF793F8          BL      sub_8032514  ; XREF OUT: 0x08032514:sub_8032514
  080643EE  CEF7D7F8          BL      sub_80325A0  ; XREF OUT: 0x080325A0:sub_80325A0
  080643F2  E0F70BFD          BL      sub_8044E0C  ; XREF OUT: 0x08044E0C:sub_8044E0C
  080643F6  DFF81844          LDR.W   R4, =word_20001F10  ; XREF OUT: 0x08064810:off_8064810, 0x20001F10:word_20001F10
  080643FA  0020              MOVS    R0, #0
  080643FC  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F10:word_20001F10
  080643FE  0220              MOVS    R0, #2
  08064400  E070              STRB    R0, [R4,#(word_20001F12+1 - 0x20001F10)]  ; XREF OUT: 0x20001F13
  08064402  0C20              MOVS    R0, #0xC
  08064404  A071              STRB    R0, [R4,#(word_20001F16 - 0x20001F10)]  ; XREF OUT: 0x20001F16:word_20001F16
  08064406  1820              MOVS    R0, #0x18
  08064408  E071              STRB    R0, [R4,#(word_20001F16+1 - 0x20001F10)]  ; XREF OUT: 0x20001F17
loc_806440A:
  ; XREF IN: 0x08064414(Code_Near_Jump)
  0806440A  0120              MOVS    R0, #1
  0806440C  CDF7EAF8          BL      sub_80315E4  ; XREF OUT: 0x080315E4:sub_80315E4
  08064410  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001F10:word_20001F10
  08064412  3228              CMP     R0, #0x32 ; '2'
  08064414  F9D3              BCC     loc_806440A  ; XREF OUT: 0x0806440A:loc_806440A
  08064416  00F009F8          BL      sub_806442C  ; XREF OUT: 0x0806442C:sub_806442C
  0806441A  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001E24:byte_20001E24
  0806441C  DFF8F403          LDR.W   R0, =byte_20001FBA  ; XREF OUT: 0x08064814:off_8064814, 0x20001FBA:byte_20001FBA
  08064420  0021              MOVS    R1, #0
  08064422  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08064424  E170              STRB    R1, [R4,#(word_20001F12+1 - 0x20001F10)]  ; XREF OUT: 0x20001F13
  08064426  A171              STRB    R1, [R4,#(word_20001F16 - 0x20001F10)]  ; XREF OUT: 0x20001F16:word_20001F16
  08064428  E171              STRB    R1, [R4,#(word_20001F16+1 - 0x20001F10)]  ; XREF OUT: 0x20001F17
  0806442A  31BD              POP     {R0,R4,R5,PC}
